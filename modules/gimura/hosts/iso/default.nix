{ self, inputs, ... }:
let
  inherit (self.lib)
    mkIsoWrapper
    ;
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-iso = nixosSystem {
    modules = [
      self.modules.nixos.base
      self.modules.nixos.iso

      {
        nix8.base.hostName = "nixos-iso";
      }

      self.modules.nixos.gimura-base
      self.modules.nixos.gimura-system-user

      {
        gimura.sops.enable = false;

        users.users.gimura.password = "1111";
      }

      ./_hardware.nix
    ];
  };

  perSystem = { pkgs, ... }: {
    packages.gimura-iso = mkIsoWrapper pkgs self.nixosConfigurations.gimura-iso;
  };
}
