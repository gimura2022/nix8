{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.michael-locale =
    { config, ... }:
    let
      cfg = config.michael.locale;
    in
    {
      options.michael.locale.enable = mkEnableOption "michael locale";

      config = mkIf cfg.enable {
        home.language.base = "ru_RU.UTF-8";
      };
    };
}
