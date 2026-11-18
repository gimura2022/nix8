{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-server = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      disk

      gimura-base
      gimura-system-user

      gimura-server-disko
      gimura-server-preservation

      {
        nix8 = {
          base = {
            enable = true;

            hostName = "nixos-server";
          };

          ssh.enable = true;
          russia.enable = true;
        };
      }

      ./_hardware.nix
    ];
  };
}
