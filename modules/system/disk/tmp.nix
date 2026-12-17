{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.tmp =
    { config, ... }:
    let
      cfg = config.nix8.tmp;
    in
    {
      options.nix8.tmp.enable = mkEnableOption "tmp";

      config = mkIf cfg.enable {
        boot.tmp.cleanOnBoot = true;
      };
    };
}
