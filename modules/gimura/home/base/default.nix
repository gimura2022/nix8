{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
  inherit (self.lib)
    mkDefaultHomeModule
    ;
in
{
  flake.modules.homeManager.gimura-base = {
    imports = with self.modules.homeManager; [
      gimura-zsh
      gimura-git
      gimura-nvf
      gimura-tmux
      gimura-packages
      gimura-btop
      gimura-sops
      gimura-ssh

      (mkDefaultHomeModule "gimura")
    ];

    gimura = {
      zsh.enable = mkDefault true;
      git.enable = mkDefault true;
      nvf.enable = mkDefault true;
      tmux.enable = mkDefault true;
      packages.enable = mkDefault true;
      btop.enable = mkDefault true;
      sops.enable = mkDefault true;
      ssh.enable = mkDefault true;
    };
  };
}
