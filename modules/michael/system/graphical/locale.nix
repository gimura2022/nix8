{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-locale =
    { config, ... }:
    let
      cfg = config.michael.locale;
    in
    {
      options.michael.locale.enable = mkEnableOption "michael locale";

      config = mkIf cfg.enable {
        i18n = {
          defaultLocale = "ru_RU.UTF-8";

          extraLocales = [
            "ru_RU.UTF-8/UTF-8"
            "en_US.UTF-8/UTF-8"
          ];
        };
      };
    };
}
