{ lib, ... }:
let
  inherit (lib)
    mkOption
    mkEnableOption
    mkIf
    optionalAttrs
    types
    ;
in
{
  flake.modules.nixos.boot =
    { config, ... }:
    let
      cfg = config.nix8.boot;
    in
    {
      options.nix8.boot = {
        enable = mkEnableOption "boot";

        uefi = mkOption {
          type = types.bool;

          description = ''
            Whether to setup bootloader for uefi.
          '';

          default = false;
        };
      };

      config = mkIf cfg.enable {
        boot.loader = {
          grub = {
            enable = true;

            efiSupport = true;
            efiInstallAsRemovable = true;
          } // optionalAttrs cfg.uefi {
            device = "nodev";
          };

          efi.canTouchEfiVariables = cfg.uefi;
        };
      };
    };
}
