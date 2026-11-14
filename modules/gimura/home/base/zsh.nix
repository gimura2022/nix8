{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-zsh =
    { pkgs, config, ... }:
    let
      cfg = config.gimura.zsh;
    in
    {
      options.gimura.zsh.enable = mkEnableOption "gimura zsh";

      config = mkIf cfg.enable {
        home.packages = with pkgs; [ git ];

        programs.zsh = {
          enable = true;

          enableCompletion = true;
          autosuggestion.enable = true;
          syntaxHighlighting.enable = true;

          oh-my-zsh = {
            enable = true;

            plugins = [
              "git"
            ];

            theme = "fishy";
          };

          plugins = [
            {
              name = "vi-mode";
              file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
              src = pkgs.zsh-vi-mode;
            }
          ];
        };
      };
    };
}
