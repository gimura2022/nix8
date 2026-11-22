{ self, ... }:
{
  flake.modules.nixos.gimura-server-disk = {
    imports = with self.modules.nixos; [
      disk
    ];

    nix8.preservation.enable = false;

    disko.devices = {
      disk = {
        one = {
          device = "/dev/sda";
          type = "disk";

          content = {
            type = "gpt";

            partitions = {
              boot = {
                size = "1M";
                type = "EF02";
              };

              esp = {
                size = "512M";
                type = "EF00";

                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "umask=0077" ];
                };
              };

              swap = {
                size = "32G";

                content = {
                  type = "swap";
                  resumeDevice = true;
                };
              };

              primary = {
                size = "100%";

                content = {
                  type = "lvm_pv";
                  vg = "pool";
                };
              };
            };
          };
        };

        two = {
          device = "/dev/sdb";
          type = "disk";

          content = {
            type = "gpt";

            partitions = {
              boot = {
                size = "1M";
                type = "EF02";
              };

              primary = {
                size = "100%";

                content = {
                  type = "lvm_pv";
                  vg = "pool";
                };
              };
            };
          };
        };
      };

      lvm_vg.pool = {
        type = "lvm_vg";

        lvs.root = {
          size = "100%";

          content = {
            type = "btrfs";
            extraArgs = [ "-f" ];
            mountpoint = "/";
          };
        };
      };
    };
  };
}
