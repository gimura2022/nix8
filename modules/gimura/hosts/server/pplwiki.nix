{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (self.lib.gimura.server)
    pplwikiPort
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

    modules.nixos.gimura-server-pplwiki = {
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

        config = { pkgs, ... }: {
          imports = with self.modules.nixos; [
            container-guest
          ];

          networking.firewall.allowedTCPPorts = [ 80 ];

          services.mediawiki = {
            enable = true;

            name = "Unofficial_Pepeland_Wiki";

            extensions.TemplateStyles = pkgs.fetchzip {
              url = "https://extdist.wmflabs.org/dist/extensions/TemplateStyles-REL1_40-c639c7a.tar.gz";
              hash = "sha256-YBL0Cs4hDSNnoutNJSJBdLsv9zFWVkzo7m5osph8QiY=";
            };
          };
        };
      };
    };
  };
}
