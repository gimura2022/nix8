{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-plasma =
    { config, ... }:
    let
      cfg = config.michael.plasma;
    in
    {
      options.michael.plasma.enable = mkEnableOption "michael plasma";

      config = mkIf cfg.enable {
        services.desktopManager.plasma6.enable = true;
      };
    };
}
