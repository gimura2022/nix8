{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-packages =
    { pkgs, config, ... }:
    let
      cfg = config.gimura.packages;
    in
    {
      options.gimura.packages.enable = mkEnableOption "gimura packages";

      config = mkIf cfg.enable {
        home.packages = with pkgs; [
          fd
          ffmpeg
          bc
          pv
          gcc
          gnumake

          fastfetch
          cpufetch
        ];
      };
    };
}
