{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.michael-xdg =
    { pkgs, config, ... }:
    let
      cfg = config.michael.xdg;
    in
    {
      options.michael.xdg.enable = mkEnableOption "michael xdg";

      config = mkIf cfg.enable {
        xdg = {
          enable = true;

          portal = {
            enable = true;

            extraPortals = with pkgs; [
              kdePackages.xdg-desktop-portal-kde
              xdg-desktop-portal-gtk
            ];

            config.common.default = [
              "kde"
              "gtk"
            ];
          };
        };
      };
    };
}
