{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.michael-iso = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      graphical
      iso

      michael-base
      michael-graphical
      michael-system-user

      {
        nix8.base.hostName = "michael-iso";

        michael = {
          sops.enable = false;
          passwords.enable = false;
        };

        users.users.michael.password = "1111";

        time.timeZone = "Europe/Moscow";
      }

      ./_hardware.nix
    ];
  };
}
