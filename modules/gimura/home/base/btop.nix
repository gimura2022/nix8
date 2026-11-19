{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-btop =
    { config, ... }:
    let
      cfg = config.gimura.btop;
    in
    {
      options.gimura.btop.enable = mkEnableOption "btop";

      config = mkIf cfg.enable {
        programs.btop.enable = true;
      };
    };
}
