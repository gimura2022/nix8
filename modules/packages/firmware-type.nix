{
  perSystem = { pkgs, ... }: {
    packages.firmware-type = pkgs.writeShellScriptBin "firmware-type" ''
      [ -d /sys/firmware/efi ] && echo "It's UEFI" || echo "It's BIOS"
    '';
  };
}
