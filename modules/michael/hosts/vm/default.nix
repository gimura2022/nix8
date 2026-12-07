{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.michael-vm = nixosSystem {
    modules = with self.modules.nixos; [
      base
      graphical
      vm

      michael-base
      michael-graphical
      michael-system-user

      {
        nix8.base.hostName = "michael-vm";

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };
}
