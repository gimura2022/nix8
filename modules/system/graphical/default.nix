{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.graphical = {
    imports = with self.modules.nixos; [
      audio
      video
    ];

    nix8 = {
      audio.enable = mkDefault true;
      video.enable = mkDefault true;
    };
  };
}
