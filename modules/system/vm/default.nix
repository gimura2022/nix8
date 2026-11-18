{
  flake.modules.nixos.vm = {
    nix8.boot.uefi = true;

    fileSystems."/" = {
      device = "/dev/vda1";
      fsType = "ext4";
    };
  };
}
