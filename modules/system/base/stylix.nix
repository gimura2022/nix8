{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkOption
    mkIf
    types
    ;
in
{
  flake.modules.nixos.stylix =
    {
      pkgs,
      config,
      options,
      ...
    }:
    let
      cfg = config.nix8.stylix;
      opt = options.nix8.stylix;
    in
    {
      imports = [
        inputs.stylix.nixosModules.stylix
      ];

      options.nix8.stylix = {
        enable = mkEnableOption "stylix";

        base16Theme = mkOption {
          type = types.str;

          description = ''
            Stylix theme from base16-schemes that will be applyed to the system.

            One of `nix8.stylix.base16Theme' or `nix8.stylix.themeFile' must be set.
          '';

          example = "catppuccin-mocha";
        };

        themeFile = mkOption {
          type = types.path;

          description = ''
            Stylix theme file that will be applyed to the system.

            One of `nix8.stylix.base16Theme' or `nix8.stylix.themeFile' must be set.
          '';

          example = "\${pkgs.base16-schemes}/share/themes/\${cfg.theme}.yaml";
        };
      };

      config = mkIf cfg.enable {
        assertions = [
          {
            assertion = !(opt.base16Theme.isDefined && opt.themeFile.isDefined);
            message = "Can not set both base16Theme and themeFile";
          }
          {
            assertion = opt.base16Theme.isDefined || opt.themeFile.isDefined;
            message = "One of base16Theme or themeFile must be set.";
          }
        ];

        stylix = {
          enable = true;
          enableReleaseChecks = false;

          base16Scheme =
            if opt.themeFile.isDefined then
              cfg.themeFile
            else
              "${pkgs.base16-schemes}/share/themes/${cfg.base16Theme}.yaml";
        };
      };
    };
}
