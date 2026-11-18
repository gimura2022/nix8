{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkForce
    mkIf
    mkImageMediaOverride
    ;
in
{
  flake.modules.nixos.iso =
    {
      pkgs,
      config,
      modulesPath,
      ...
    }:
    let
      cfg = config.nix8.iso;
    in
    {
      imports = [
        "${modulesPath}/installer/cd-dvd/iso-image.nix"
      ];

      options.nix8.iso.enable = mkEnableOption "iso";

      config = mkIf cfg.enable {
        nix8.ssh.enable = true;

        image.baseName = mkForce "nix8-live";

        isoImage = {
          makeEfiBootable = true;
          makeUsbBootable = true;
        };

        fileSystems = mkImageMediaOverride config.lib.isoFileSystems;

        hardware.enableAllHardware = true;

        boot = {
          loader.grub.memtest86.enable = true;

          kernelPackages = pkgs.linuxPackages_latest;
          supportedFilesystems = mkForce [
            "btrfs"
            "reiserfs"
            "vfat"
            "f2fs"
            "xfs"
            "ntfs"
            "cifs"
          ];
        };
      };
    };
}
