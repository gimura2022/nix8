{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.homeManager.michael-base = {
    imports = with self.modules.homeManager; [
      base

      michael-ssh
      michael-locale
    ];

    nix8.base.username = "michael";

    michael = {
      ssh.enable = mkDefault true;
      locale.enable = mkDefault true;
    };
  };
}
