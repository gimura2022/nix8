{ self, ... }:
{
  flake.modules.nixos.gimura-server-cgit = {
    networking.firewall.allowedTCPPorts = [ 18080 ];

    containers.cgit = {
      autoStart = true;
      privateNetwork = true;

      hostAddress = "192.168.100.10";
      localAddress = "192.168.100.11";

      forwardPorts = [
        {
          containerPort = 80;
          hostPort = 18080;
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

        services.cgit."git.gimura.stranik.dev" = {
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
}
