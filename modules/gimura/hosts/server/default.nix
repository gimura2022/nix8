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
      gimura-server-cgit
      gimura-server-pplwiki

      {
        nix8 = {
          base.hostName = "nixos-server";
          container.host.interface = "enp4s0";
        };

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };
}
