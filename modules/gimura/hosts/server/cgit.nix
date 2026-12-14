{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (self.lib.gimura.server)
    cgitPort
    ;
  inherit (self.lib.gimura.server.constants)
    domain
    ;
in
{
  options.flake.lib.gimura.server.cgitPort = mkOption {
    type = types.port;

    description = ''
      Port that will be exposed for cgit.
    '';
  };

  config.flake = {
    lib.gimura.server.cgitPort = 18080;

    modules.nixos.gimura-server-cgit = {
      networking.firewall.allowedTCPPorts = [ cgitPort ];

      containers.cgit = {
        autoStart = true;
        privateNetwork = true;

        hostAddress = "192.168.100.10";
        localAddress = "192.168.100.11";

        forwardPorts = [
          {
            containerPort = 80;
            hostPort = cgitPort;
            protocol = "tcp";
          }
        ];

        bindMounts = {
          "/srv/git" = {
            hostPath = "/srv/git";
            isReadOnly = true;
          };
        };

        config = { pkgs, ... }: {
          imports = with self.modules.nixos; [
            container-guest
          ];

          environment.systemPackages = with pkgs; [ git ];

          networking.firewall.allowedTCPPorts = [ 80 ];

          services.cgit."git.${domain}" = {
            enable = true;

            gitHttpBackend.checkExportOkFiles = false;

            repos.nix8 = {
              desc = "Nixos configuration.";
              owner = "gimura";

              path = "/srv/git/nix8.git";
            };
          };
        };
      };
    };
  };
}
