{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.video =
    { config, ... }:
    let
      cfg = config.nix8.video;
    in
    {
      options.nix8.video.enable = mkEnableOption "video";

      config = mkIf cfg.enable {
        hardware.graphics.enable = true;
      };
    };
}
