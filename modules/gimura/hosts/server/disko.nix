{
  flake.modules.nixos.gimura-server-disko = {
    fileSystems = {
      "/nix".neededForBoot = true;
      "/persistent".neededForBoot = true;
    };

    disko.devices = {
      nodev."/" = {
        fsType = "tmpfs";

        mountOptions = [
          "size=25%"
          "mode=755"
        ];
      };

      disk = {
        disk1 = {
          device = "/dev/sda";
          type = "disk";

          content = {
            type = "gpt";

            partitions = {
              boot = {
                name = "boot";
                size = "1M";
                type = "EF02";
              };

              esp = {
                name = "ESP";
                size = "500M";
                type = "EF00";

                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                };
              };

              swap = {
                size = "32G";

                content = {
                  type = "swap";
                  resumeDevice = true;
                };
              };

              root = {
                name = "root1";
                size = "100%";

                content = {
                  type = "lvm_pv";
                  vg = "pool";
                };
              };
            };
          };
        };

        disk2 = {
          device = "/dev/sdb";
          type = "disk";

          content = {
            type = "gpt";

            partitions.root = {
              name = "root2";
              size = "100%";

              content = {
                type = "lvm_pv";
                vg = "pool";
              };
            };
          };
        };
      };

      lvm_vg.pool = {
        type = "lvm_vg";

        lvs.root = {
          size = "100%FREE";

          content = {
            type = "btrfs";
            extraArgs = [ "-f" ];
            
            subvolumes = {
              "/persistent" = {
                mountOptions = ["subvol=persistent" "noatime"];
                mountpoint = "/persistent";
              };

              "/nix" = {
                mountOptions = ["subvol=nix" "noatime"];
                mountpoint = "/nix";
              };
            };
          };
        };
      };
    };
  };
}
