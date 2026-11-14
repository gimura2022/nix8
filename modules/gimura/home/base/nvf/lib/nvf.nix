{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (lib.generators)
    mkLuaInline
    ;
  inherit (lib.trivial)
    boolToString
    ;
in
{
  options.flake.lib.gimura.nvf = mkOption {
    type = types.raw;

    description = ''
      Utility functions for configuring nvf.
    '';
  };

  config.flake.lib.gimura.nvf = rec {
    mkLangHomeModule = langName: indentConf: mkLangHomeModule' { inherit langName indentConf; };

    mkLangHomeModule' =
      {
        langName,
        lspName ? langName,
        indentConf,
      }:
      {
        imports = [
          (mkLspHomeModule lspName)
          (mkIndentHomeModule { inherit langName indentConf; })
        ];
      };

    mkIndentHomeModule =
      { langName, indentConf }:
      {
        programs.nvf.settings.vim.autocmds = [
          {
            event = [ "FileType" ];
            pattern = [ langName ];

            callback =
              let
                inherit (indentConf)
                  tabstop
                  shiftwidth
                  expandtab
                  ;
              in
              mkLuaInline ''
                function()
                  vim.bo.tabstop = ${toString tabstop}
                  vim.bo.shiftwidth = ${toString shiftwidth}
                  vim.bo.expandtab = ${boolToString expandtab}
                end
              '';
          }
        ];
      };

    hugeIndent = mkIndentConf {
      tabstop = 8;
      expandtab = false;
    };

    mediumIndent = mkIndentConf {
      tabstop = 4;
      expandtab = true;
    };

    smallIndent = mkIndentConf {
      tabstop = 2;
      expandtab = true;
    };

    mkIndentConf =
      {
        tabstop,
        shiftwidth ? tabstop,
        expandtab ? false,
      }:
      {
        inherit tabstop shiftwidth expandtab;
      };

    mkLspHomeModule = lspName: {
      programs.nvf.settings.vim.languages.${lspName}.enable = true;
    };
  };
}
