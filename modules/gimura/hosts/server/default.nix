{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-server = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      server

      gimura-base
      gimura-system-user

      gimura-server-disk
      gimura-server-git
      gimura-server-nix-cache
      gimura-server-wg

      {
        nix8 = {
          base.hostName = "nixos-server";
          container.host.interface = "enp4s0";
        };

        networking = {
          firewall.allowedTCPPorts = [ 25565 24454 ];

          nat.forwardPorts = [
            {
              sourcePort = 25565;
              proto = "tcp";
              destination = "10.233.3.2:25565";
            }
            {
              sourcePort = 24454;
              proto = "udp";
              destination = "10.233.3.2:24454";
            }
          ];
        };

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };
}
