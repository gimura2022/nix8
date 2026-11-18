{ self, inputs, ... }:
let
  inherit (self.lib)
    mkVmWrapper
    ;
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-vm = nixosSystem {
    modules = with self.modules.nixos; [
      base
      vm
      russia

      gimura-base
      gimura-system-user

      {
        nix8.base.hostName = "nixos-vm";
      }

      ./_hardware.nix
    ];
  };

  perSystem = { pkgs, ... }: {
    packages.gimura-vm = mkVmWrapper pkgs self.nixosConfigurations.gimura-vm;
  };
}
