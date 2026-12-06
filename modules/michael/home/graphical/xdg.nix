{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.michael-xdg =
    { config, ... }:
    let
      cfg = config.michael.xdg;
    in
    {
      options.michael.xdg.enable = mkEnableOption "michael xdg";

      config = mkIf cfg.enable {
        xdg.enable = true;
      };
    };
}
