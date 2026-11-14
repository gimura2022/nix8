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
    modules = [
      self.modules.nixos.base

      {
        nix8.base.hostName = "nixos-vm";
      }

      self.modules.nixos.gimura-base
      self.modules.nixos.gimura-system-user

      ./_hardware.nix
    ];
  };

  perSystem = { pkgs, ... }: {
    packages.gimura-vm = mkVmWrapper pkgs self.nixosConfigurations.gimura-vm;
  };
}
