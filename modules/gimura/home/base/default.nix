{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.homeManager.gimura-base = {
    imports = with self.modules.homeManager; [
      base

      gimura-zsh
      gimura-git
      gimura-nvf
      gimura-tmux
      gimura-packages
      gimura-btop
      gimura-ssh
      gimura-comma
    ];

    nix8.base.username = "gimura";

    gimura = {
      zsh.enable = mkDefault true;
      git.enable = mkDefault true;
      nvf.enable = mkDefault true;
      tmux.enable = mkDefault true;
      packages.enable = mkDefault true;
      btop.enable = mkDefault true;
      ssh.enable = mkDefault true;
      comma.enable = mkDefault true;
    };
  };
}
