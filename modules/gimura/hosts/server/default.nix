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
      disk

      gimura-base
      gimura-system-user

      gimura-server-disko
      gimura-server-preservation

      {
        nix8 = {
          ssh.enable = true;

          base.hostName = "nixos-server";
        };
      }

      ./_hardware.nix
    ];
  };
}
