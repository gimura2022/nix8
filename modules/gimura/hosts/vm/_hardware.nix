{
  nixpkgs.hostPlatform = "x86_64-linux";

  fileSystems."/" = {
    device = "nodev";
    fsType = "ext4";
  };
}
