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
      russia
      vm

      gimura-base
      gimura-system-user

      {
        nix8 = {
          base = {
            enable = true;

            hostName = "nixos-vm";
          };

          russia.enable = true;
          vm.enable = true;
        };
      }

      ./_hardware.nix
    ];
  };

  perSystem = { pkgs, ... }: {
    packages.gimura-vm = mkVmWrapper pkgs self.nixosConfigurations.gimura-vm;
  };
}
