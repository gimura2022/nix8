{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-stylix =
    { config, ... }:
    let
      cfg = config.michael.stylix;
    in
    {
      options.michael.stylix.enable = mkEnableOption "michael stylix";

      config = mkIf cfg.enable {
        nix8.stylix.base16Theme = "catppuccin-mocha";
      };
    };
}
