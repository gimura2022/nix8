{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.boot =
    { config, ... }:
    let
      cfg = config.nix8.boot;
    in
    {
      options.nix8.boot.enable = mkEnableOption "boot";

      config = mkIf cfg.enable {
        boot.loader = {
          systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
        };
      };
    };
}
