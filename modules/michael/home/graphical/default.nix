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
    ];

    michael.plasma.enable = mkDefault true;
  };
}
