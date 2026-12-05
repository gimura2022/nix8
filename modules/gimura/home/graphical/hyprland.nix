{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-hyprland =
    { config, ... }:
    let
      cfg = config.gimura.hyprland;
    in
    {
      options.gimura.hyprland.enable = mkEnableOption "gimura hyprland";

      config = mkIf cfg.enable {
        wayland.windowManager.hyprland = {
          enable = true;
        };
      };
    };
}
