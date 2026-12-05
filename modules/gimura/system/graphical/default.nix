{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.gimura-graphical = {
    imports = with self.modules.nixos; [
      gimura-greetd
    ];

    gimura.greetd.enable = mkDefault true;

    nix8.home.users.gimura.imports = with self.modules.homeManager; [
      gimura-graphical
    ];

    users.users.gimura.extraGroups = [
      "input"
      "audio"
      "video"
    ];
  };
}
