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

      system.build.vmWithSecrets = pkgs.writeShellScriptBin "vm-run-wrapper" ''
        TMPDIR=$(mktemp -d)

        RAWIMAGE="$TMPDIR"/"rawimage"
        export NIX_DISK_IMAGE="$TMPDIR"/"nixos-vm.qcow2"

        ${pkgs.qemu}/bin/qemu-img create -f raw "$RAWIMAGE" "1024M"
        ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L nixos "$RAWIMAGE"
        ${pkgs.qemu}/bin/qemu-img convert -f raw -O qcow2 "$RAWIMAGE" "$NIX_DISK_IMAGE"

        rm "$RAWIMAGE"

        mkdir -p "$TMPDIR"/storage/nix8
        cp -r "$1"/* "$TMPDIR"/storage/nix8

        mkdir -p "$TMPDIR"/repo/nix8
        ${pkgs.git}/bin/git clone "$2" "$TMPDIR"/repo/nix8

        echo "run
        mount /dev/sda /
        mkdir /var
        mkdir /var/lib
        mkdir /var/lib/nix8
        copy-in $TMPDIR/storage/nix8 /var/lib/
        mkdir /etc
        mkdir /etc/nix8
        copy-in $TMPDIR/repo/nix8 /etc"| ${pkgs.libguestfs-with-appliance}/bin/guestfish -a "$NIX_DISK_IMAGE"

        echo "$TMPDIR"
        echo "Disk image with secrets was generated successfuly"

        exec ${config.system.build.vm}/bin/run-nixos-vm-vm -nic user,hostfwd=tcp::60022-:22
      '';
    };
  };
}
