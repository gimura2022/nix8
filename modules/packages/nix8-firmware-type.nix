{
  perSystem = { pkgs, ... }: {
    packages.nix8-firmware-type = pkgs.writeShellScriptBin "nix8-firmware-type" ''
      [ -d /sys/firmware/efi ] && echo "It's UEFI" || echo "It's BIOS"
    '';
  };
}
