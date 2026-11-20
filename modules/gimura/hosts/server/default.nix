{ self, inputs, lib, ... }:
let
  inherit (lib)
    mkForce
    ;
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-server = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      disk

      gimura-base
      gimura-system-user

      gimura-server-disko

      {
        nix8 = {
          base.hostName = "nixos-server";

          ssh.enable = true;
          preservation.enable = false;
        };

        nix.gc.automatic = mkForce false;
      }

      ./_hardware.nix
    ];
  };
}
