{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-nvf-nvimtree =
    { config, ... }:
    let
      cfg = config.gimura.nvf.nvimtree;
    in
    {
      options.gimura.nvf.nvimtree.enable = mkEnableOption "gimura nvf nvimtree";

      config = mkIf cfg.enable {
        programs.nvf.settings.vim = {
          filetree.nvimTree = {
            enable = true;
            openOnSetup = false;

            setupOpts.git = {
              enable = true;
              ignore = false;
            };
          };

          keymaps = [
            {
              key = "<C-z>";
              mode = [ "n" ];
              action = "<cmd>NvimTreeToggle<CR>";
            }
          ];
        };
      };
    };
}
