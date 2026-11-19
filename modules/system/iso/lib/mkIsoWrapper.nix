{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.mkIsoWrapper = mkOption {
    type = types.raw;

    description = ''
      Create package that wraps iso build process and injects
      secret files into final image.
    '';
  };

  config.flake.lib.mkIsoWrapper =
    pkgs: configuration:
    let
      inherit (configuration.config.system.build)
        isoImage
        ;
      inherit (configuration.config.system.build.isoImage)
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
}
