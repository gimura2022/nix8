{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
  inherit (self.lib.gimura.nvf)
    mkLangHomeModule
    mkLangHomeModule'
    smallIndent
    mediumIndent
    hugeIndent
    ;
in
{
  flake.modules.homeManager.gimura-nvf-langs =
    { config, ... }:
    let
      cfg = config.gimura.nvf.langs;
    in
    {
      imports = [
        (mkLangHomeModule' {
          langName = "c";
          lspName = "clang";
          indentConf = hugeIndent;
        })
        (mkLangHomeModule "nix" smallIndent)
        (mkLangHomeModule "python" mediumIndent)
      ];

      options.gimura.nvf.langs.enable = mkEnableOption "gimura nvf langs";

      config = mkIf cfg.enable {
        programs.nvf.settings.vim = {
          syntaxHighlighting = true;

          lsp.enable = true;
          languages.enableTreesitter = true;

          treesitter = {
            enable = true;
            highlight.enable = true;
          };
        };
      };
    };
}
