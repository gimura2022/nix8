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
    { pkgs, config, ... }:
    let
      cfg = config.nix8.stylix;
    in
    {
      imports = [
        inputs.stylix.nixosModules.stylix
      ];

      options.nix8.stylix = {
        enable = mkEnableOption "stylix";

        theme = mkOption {
          type = types.str;

          description = ''
            Stylix theme that will be applyed to the system.
          '';

          example = "catppuccin-mocha";

          default = throw ''
            Stylix theme is not set.

            Please set `nix8.stylix.theme' to build system configuration.
          '';
        };
      };

      config = mkIf cfg.enable {
        stylix = {
          enable = true;
          enableReleaseChecks = false;

          base16Scheme = "${pkgs.base16-schemes}/share/themes/${cfg.theme}.yaml";
        };
      };
    };
}
