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
        nix8.base.hostName = "nixos-iso";

        gimura = {
          sops.enable = false;
          passwords.enable = false;
        };

        users.users.gimura.password = "1111";

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };

  perSystem = { pkgs, ... }: {
    packages.gimura-iso = mkIsoWrapper pkgs self.nixosConfigurations.gimura-iso;
  };
}
