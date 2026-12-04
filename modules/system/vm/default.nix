{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  flake.modules.nixos.vm = { pkgs, config, ... }: {
    options.system.build.vmWithSecrets = mkOption {
      type = types.raw;

      description = ''
        Run virtual machine with secrets installed.
      '';
    };

    config = {
      nix8.boot.uefi = true;

      fileSystems."/" = {
        device = "nodev";
        fsType = "ext4";
      };

      system.build.vmWithSecrets = pkgs.writeShellScriptBin "run-${config.networking.hostName}-vm-wrapper" ''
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

        RAWIMAGE="$TMPDIR"/image.raw
        QCOW2IMAGE="$TMPDIR"/image.qcow2
        STORAGE="$TMPDIR"/storage
        REPO="$TMPDIR"/repo

        ${pkgs.qemu}/bin/qemu-img create -f raw "$RAWIMAGE" "1024M"
        ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L nixos "$RAWIMAGE"
        ${pkgs.qemu}/bin/qemu-img convert -f raw -O qcow2 "$RAWIMAGE" "$QCOW2IMAGE"

        rm "$RAWIMAGE"

        mkdir -p "$STORAGE"/nix8
        cp -r "$HOST_STORAGE"/* "$STORAGE"/nix8

        mkdir -p "$REPO"/nix8
        ${pkgs.git}/bin/git clone "$HOST_REPO" "$REPO"/nix8

        echo "run
        mount /dev/sda /
        mkdir /var
        mkdir /var/lib
        mkdir /var/lib/nix8
        copy-in $STORAGE/nix8 /var/lib/
        mkdir /etc
        mkdir /etc/nix8
        copy-in $REPO/nix8 /etc" | ${pkgs.libguestfs-with-appliance}/bin/guestfish -a "$QCOW2IMAGE"

        export NIX_DISK_IMAGE="$QCOW2IMAGE"

        exec ${config.system.build.vm}/bin/run-${config.networking.hostName}-vm
      '';
    };
  };
}
