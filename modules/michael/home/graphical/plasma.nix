{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.michael-plasma =
    { pkgs, config, ... }:
    let
      cfg = config.michael.plasma;
    in
    {
      imports = [
        inputs.plasma-manager.homeModules.plasma-manager
      ];

      options.michael.plasma.enable = mkEnableOption "michael plasma";

      config = mkIf cfg.enable {
        programs.plasma = {
          enable = true;

          workspace.wallpaper = "${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/ColdRipple/contents/images/1920x1080.jpg";
        };
      };
    };
}
