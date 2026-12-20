{ self, inputs, lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (self.lib.gimura.server)
    mailPort
    ;
  inherit (self.lib.gimura.server.constants)
    domain
    ;
in
{
  options.flake.lib.gimura.server.mailPort = mkOption {
    type = types.port;

    description = ''
      Port that will be exposed for mail.
    '';
  };

  config.flake = {
    lib.gimura.server.mailPort = 28080;

    modules.nixos.gimura-server-mail = { config, ... }: {
      sops.secrets.gimura-server-gimura-mailbox-password = { };

      networking.firewall.allowedTCPPorts = [ mailPort ];

      containers.mail = {
        autoStart = true;
        privateNetwork = true;

        hostAddress = "192.168.101.10";
        localAddress = "192.168.101.11";

        forwardPorts = [
          {
            containerPort = 80;
            hostPort = mailPort;
            protocol = "tcp";
          }
        ];

        bindMounts =
          let
            gimuraPasswordSecretPath = config.sops.secrets.gimura-server-gimura-mailbox-password.path;
          in
          {
            ${gimuraPasswordSecretPath} = {
              hostPath = gimuraPasswordSecretPath;
              isReadOnly = true;
            };
          };

        config = {
          imports = with self.modules.nixos; [
            inputs.nixos-mailserver.nixosModules.default

            container-guest
          ];

          networking.firewall.allowedTCPPorts = [ 80 ];

          security.acme.acceptTerms = true;

          services = {
            nginx = {
              enable = true;

              virtualHosts."mail.${domain}".enableACME = true;
            };

            unbound.enable = true;
          };

          mailserver = {
            enable = true;

            fqdn = "mail.${domain}";
            domains = [ domain ];

            x509.useACMEHost = config.mailserver.fqdn;

            stateVersion = 5;

            accounts."gimura@${domain}".hashedPasswordFile = config.sops.secrets.gimura-server-gimura-mailbox-password.path;
          };
        };
      };
    };
  };
}
