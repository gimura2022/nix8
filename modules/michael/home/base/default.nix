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
    ];

    nix8.base.username = "michael";

    michael.ssh.enable = mkDefault true;
  };
}
