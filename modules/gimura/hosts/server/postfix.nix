{ self, lib, ... }:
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
    lib.gimura.server.mailPort = 22825;

    modules.nixos.gimura-server-postfix = {
      networking.firewall.allowedTCPPorts = [ mailPort ];

      containers.mail = {
        autoStart = true;
        privateNetwork = true;

        hostAddress = "192.168.100.12";
        localAddress = "192.168.100.13";

        forwardPorts = [
          {
            containerPort = 25;
            hostPort = mailPort;
            protocol = "tcp";
          }
        ];

        config = {
          imports = with self.modules.nixos; [
            container-guest
          ];

          networking.firewall.allowedTCPPorts = [ 25 ];

          services.postfix = {
            inherit domain;

            enable = true;
            enableSubmission = true;
            enableSubmissions = true;

            hostname = "mail.${domain}";
          };
        };
      };
    };
  };
}
