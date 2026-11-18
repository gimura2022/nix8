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
    modules = with self.modules.nixos; [
      base
      russia
      iso

      gimura-base
      gimura-system-user

      {
        nix8 = {
          base = {
            enable = true;

            hostName = "nixos-iso";
          };

          russia.enable = true;
          iso.enable = true;
        };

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
