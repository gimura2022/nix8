{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-stylix =
    { config, ... }:
    let
      cfg = config.gimura.stylix;
    in
    {
      options.gimura.stylix.enable = mkEnableOption "gimura stylix";

      config = mkIf cfg.enable {
        nix8.stylix.base16Theme = "catppuccin-mocha";
      };
    };
}
