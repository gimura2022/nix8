{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-nvf-lualine =
    { config, ... }:
    let
      cfg = config.gimura.nvf.lualine;
    in
    {
      options.gimura.nvf.lualine.enable = mkEnableOption "gimura nvf lualine";

      config = mkIf cfg.enable {
        programs.nvf.settings.vim.statusline.lualine.enable = true;
      };
    };
}
