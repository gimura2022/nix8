{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.mkVmWrapper = mkOption {
    type = types.raw;

    description = ''
      Create package that wraps virtual machine runner
      and automaticly copy all secret keys to the virtual machine.
    '';
  };

  config.flake.lib.mkVmWrapper =
    pkgs: configuration:
    pkgs.writeShellScriptBin "vm-run-wrapper" ''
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

      exec ${configuration.config.system.build.vm}/bin/run-nixos-vm-vm -nic user,hostfwd=tcp::60022-:22
    '';
}
