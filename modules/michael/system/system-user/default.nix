{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.michael-system-user = {
    imports = with self.modules.nixos; [
      michael-sops
      michael-stylix
      michael-passwords
    ];

    michael = {
      stylix.enable = mkDefault true;
      sops.enable = mkDefault true;
      passwords.enable = mkDefault true;

      base.isWheel = true;
    };
  };
}
