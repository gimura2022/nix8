{ self, ... }:
{
  flake.modules.nixos.gimura-server-cgit = {
    containers.cgit = {
      autoStart = true;
      privateNetwork = true;

      hostAddress = "192.168.100.10";
      localAddress = "192.168.100.11";

      config = {
        imports = with self.modules.nixos; [
          container-guest
        ];

        networking.firewall.allowedTCPPorts = [ 80 ];

        services.cgit = {
          enable = true;

          repos.nix8 = {
            desc = "Nixos configuration.";
            path = "/srv/git/nix8.git";
          };
        };
      };
    };
  };
}
