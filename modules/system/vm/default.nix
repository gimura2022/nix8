{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.vm =
    { pkgs, config, ... }:
    let
      cfg = config.nix8.vm;
    in
    {
      options.nix8.vm.enable = mkEnableOption "vm";

      config = mkIf cfg.enable {
        fileSystems = {
          "/" = {
            device = "/dev/disk/by-partuuid/F222513B-DED1-49FA-B591-20CE86A2FE7F";
            fsType = "ext4";
          };

          "/boot" = {
            device = "/dev/disk/by-partuuid/1C06F03B-704E-4657-B9CD-681A087A2FDC";
            fsType = "vfat";
          };
        };

        boot.loader.grub.device = "/dev/disk/by-uuid/97FD5997-D90B-4AA3-8D16-C1723AEA73C";

        system.build.qcow = import "${pkgs.path}/nixos/lib/make-disk-image.nix" {
          inherit lib config pkgs;

          diskSize = 1024;
          format = "qcow2";
          partitionTableType = "hybrid";
        };
      };
    };
}
