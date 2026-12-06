{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.michael-firefox =
    { config, ... }:
    let
      cfg = config.michael.firefox;
    in
    {
      options.michael.firefox.enable = mkEnableOption "michael firefox";

      config = mkIf cfg.enable {
        stylix.targets.firefox.profileNames = [ "default" ];

        programs.firefox = {
          enable = true;

          languagePacks = [ "ru" ];

          profiles.default = {
            id = 0;
            isDefault = true;
          };
        };
      };
    };
}
