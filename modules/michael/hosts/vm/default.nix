{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.netbox-vm = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      vm

      michael-base
      michael-system-user

      {
        nix8.base.hostName = "michael-vm";

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };
}
