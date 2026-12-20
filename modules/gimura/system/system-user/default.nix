{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.gimura-system-user = {
    imports = with self.modules.nixos; [
      gimura-sops
      gimura-stylix
      gimura-passwords
      gimura-nix
    ];

    gimura = {
      stylix.enable = mkDefault true;
      sops.enable = mkDefault true;
      passwords.enable = mkDefault true;
      nix.enable = mkDefault true;

      base = {
        isWheel = true;
        isConfigSourceEditor = true;
      };
    };
  };
}
