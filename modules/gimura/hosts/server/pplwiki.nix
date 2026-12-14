{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (self.lib.gimura.server)
    pplwikiPort
    ;
  inherit (self.lib.gimura.server.constants)
    domain
    ;
in
{
  options.flake.lib.gimura.server.pplwikiPort = mkOption {
    type = types.port;

    description = ''
      Port that will be exposed for pplwiki.
    '';
  };

  config.flake = {
    lib.gimura.server.pplwikiPort = 28080;

    modules.nixos.gimura-server-pplwiki = { config, ... }: {
      sops.secrets.gimura-server-pplwiki-admin-password = { };

      networking.firewall.allowedTCPPorts = [ pplwikiPort ];

      containers.pplwiki = {
        autoStart = true;
        privateNetwork = true;

        hostAddress = "192.168.100.12";
        localAddress = "192.168.100.13";

        forwardPorts = [
          {
            containerPort = 80;
            hostPort = pplwikiPort;
            protocol = "tcp";
          }
        ];

        bindMounts =
          let
            secretPath = config.sops.secrets.gimura-server-pplwiki-admin-password.path;
          in
          {
            ${secretPath} = {
              hostPath = secretPath;
              isReadOnly = true;
            };
          };

        config = { pkgs, ... }: {
          imports = with self.modules.nixos; [
            container-guest
          ];

          networking.firewall.allowedTCPPorts = [ 80 ];

          services.mediawiki = {
            enable = true;

            name = "PPLWiki";

            database.type = "postgres";

            passwordFile = config.sops.secrets.gimura-server-pplwiki-admin-password.path;

            httpd.virtualHost = {
              hostName = "pplwiki.${domain}";
              adminAddr = "admin@pplwiki.${domain}";
            };
          };
        };
      };
    };
  };
}
