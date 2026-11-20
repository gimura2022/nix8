{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-nvf-devicons =
    { config, ... }:
    let
      cfg = config.gimura.nvf.devicons;
    in
    {
      options.gimura.nvf.devicons.enable = mkEnableOption "gimura nvf devicons";

      config = mkIf cfg.enable {
        programs.nvf.settings.vim.visuals.nvim-web-devicons.enable = true;
      };
    };
}
