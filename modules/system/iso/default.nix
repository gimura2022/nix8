{ lib, ... }:
let
  inherit (lib)
    mkOption
    mkForce
    mkImageMediaOverride
    types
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
    {
      imports = [
        "${modulesPath}/installer/cd-dvd/iso-image.nix"
      ];

      options.system.build.isoWithSecretsBuilder = mkOption {
        type = types.raw;

        description = ''
          Run virtual machine with secrets installed.
        '';
      };

      config = {
        system.build.isoWithSecretsBuilder =
          let
            inherit (config.system.build)
              isoImage
              ;
            inherit (config.system.build.isoImage)
              volumeID
              bootImage
              isohybridMbrImage
              isoName
              ;
          in
          pkgs.writeShellScriptBin "iso-build-wrapper" ''
            TMPDIR=$(mktemp -d)

            SYSROOT="$TMPDIR"/sysroot

            ${pkgs.xorriso}/bin/xorriso -osirrox on -indev ${isoImage}/iso/${isoName} -extract / "$SYSROOT"

            chmod -R +w "$SYSROOT"
            mkdir -p "$SYSROOT"/var/lib/nix8/
            mkdir -p "$SYSROOT"/etc/nix8/
            cp -r "$1"/* "$SYSROOT"/var/lib/nix8/
            ${pkgs.git}/bin/git clone "$2" "$SYSROOT"/etc/nix8/

            ${pkgs.xorriso}/bin/xorriso -as mkisofs \
              -iso-level 3 \
              -volid ${volumeID} \
              -appid nixos \
              -publisher nixos \
              -graft-points \
              -full-iso9660-filenames \
              -joliet \
              -eltorito-boot ${bootImage} \
              -eltorito-catalog .boot.cat \
              -no-emul-boot -boot-load-size 4 -boot-info-table \
              --sort-weight 1 /isolinux \
              -isohybrid-mbr ${isohybridMbrImage} \
              -r \
              --sort-weight 0 / \
              -output "$TMPDIR"/${isoName} \
              "$SYSROOT"

            rm -rf "$SYSROOT"

            rm -f .result
            ln -s "$TMPDIR" .result

            echo "$TMPDIR"
            echo "Disk image with secrets was generated successfuly"
          '';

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
