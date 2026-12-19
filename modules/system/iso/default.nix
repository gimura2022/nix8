{ self, lib, ... }:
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
          pkgs.writeShellScriptBin "${config.networking.hostName}-iso-builder" ''
            HOST_STORAGE="/var/lib/nix8"
            HOST_REPO="/etc/nix8"

            usage()
            {
              echo "Usage: $0 [-h] [-r REPO] [-s STORAGE]"
              
              if [ $1 = true ]; then
                  return
              fi

              echo
              echo "Run virtual machine wrapper."
              echo -e "\t-s\t Set path to storage in host system"
              echo -e "\t-r\t Set path to repository in host system"
              echo -e "\t-h\t Print help message"
            }

            while getopts "s:r:h" opt; do
              case $opt in
                s)
                  HOST_STORAGE="$OPTARG"
                  ;;

                r)
                  HOST_REPO="$OPTARG"
                  ;;

                h)
                  usage false
                  exit 0
                  ;;
                
                \?)
                  usage true 1>&2
                  exit 1
                  ;;
              esac
            done

            if [ ! -e $HOST_STORAGE ]; then
              echo "$0: can not find $HOST_STORAGE" 2>&1
              exit 1
            fi

            if [ ! -e $HOST_REPO ]; then
              echo "$0: can not find $HOST_REPO" 2>&1
              exit 1
            fi

            TMPDIR=$(mktemp -d)

            SYSROOT="$TMPDIR"/sysroot

            ${pkgs.xorriso}/bin/xorriso -osirrox on -indev ${isoImage}/iso/${isoName} -extract / "$SYSROOT"

            chmod -R +w "$SYSROOT"
            mkdir -p "$SYSROOT"/var/lib/nix8/
            mkdir -p "$SYSROOT"/etc/nix8/

            cp -r "$HOST_STORAGE"/* "$SYSROOT"/var/lib/nix8/
            ${pkgs.git}/bin/git clone "$HOST_REPO" "$SYSROOT"/etc/nix8/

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
          '';

        environment.systemPackages = [
          self.packages.${pkgs.stdenv.hostPlatform.system}.nix8-firmware-type
        ];

        nix8.ssh.enable = true;

        image.baseName = mkForce "nix8-live";

        isoImage = {
          grubTheme = config.boot.loader.grub.theme;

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
