{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.homeManager.gimura-graphical = {
    imports = with self.modules.homeManager; [
      gimura-hyprland
    ];

    gimura.hyprland.enable = mkDefault true;
  };
}
