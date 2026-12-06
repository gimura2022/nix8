{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.michael-graphical = {
    imports = with self.modules.nixos; [
      michael-sddm
      michael-plasma
    ];

    nix8.home.users.michael.imports = with self.modules.homeManager; [
      michael-graphical
    ];

    michael = {
      sddm.enable = mkDefault true;
      plasma.enable = mkDefault true;
    };

    users.users.michael.extraGroups = [
      "input"
      "audio"
      "video"
    ];
  };
}
