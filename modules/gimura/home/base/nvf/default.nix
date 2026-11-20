{
  self,
  inputs,
  lib,
  ...
}:
let
  inherit (lib)
    mkEnableOption
    mkIf
    mkDefault
    ;
in
{
  flake.modules.homeManager.gimura-nvf =
    { config, ... }:
    let
      cfg = config.gimura.nvf;
    in
    {
      imports = with self.modules.homeManager; [
        inputs.nvf.homeManagerModules.default

        gimura-nvf-nvimtree
        gimura-nvf-langs
        gimura-nvf-devicons
      ];

      options.gimura.nvf.enable = mkEnableOption "gimura nvf";

      config = mkIf cfg.enable {
        gimura.nvf = {
          nvimtree.enable = mkDefault true;
          langs.enable = mkDefault true;
          devicons.enable = mkDefault true;
        };

        programs = {
          zsh.shellAliases.v = "nvim";

          nvf = {
            enable = true;

            defaultEditor = true;

            settings.vim = {
              viAlias = true;
              vimAlias = true;
            };
          };
        };
      };
    };
}
