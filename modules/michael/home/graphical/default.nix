{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.homeManager.michael-graphical = {
    imports = with self.modules.homeManager; [
      michael-plasma
      michael-xdg
    ];

    michael = {
      plasma.enable = mkDefault true;
      xdg.enable = mkDefault true;
    };
  };
}
