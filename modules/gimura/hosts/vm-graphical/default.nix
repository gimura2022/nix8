{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-vm-graphical = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      graphical
      vm

      gimura-base
      gimura-graphical
      gimura-system-user

      {
        nix8.base.hostName = "nixos-vm";

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };
}
