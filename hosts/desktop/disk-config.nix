{
  disko.devices = {
    disk = {
      main = {
        type = "disk";

        # NVMe: was "/dev/sda".
        #
        # TODO: confirm on the machine before using this file, then prefer the
        # stable by-id path so /dev/nvme0n1 cannot shift:
        #
        #   lsblk -o NAME,SIZE,MODEL,SERIAL
        #   -> /dev/disk/by-id/nvme-<MODEL>_<SERIAL>
        #
        # Only this string needs to change: disko handles the "p" partition
        # suffix (nvme0n1p1) itself.
        device = "/dev/disk/by-id/nvme-CT1000P310SSD8_25195013AFF3";
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };
            luks = {
              # "100%" still fills the whole 1024GB disk; no size change needed.
              size = "100%";
              content = {
                type = "luks";
                name = "crypted";
                # disable settings.keyFile if you want to use interactive password entry
                passwordFile = "/tmp/secret.key"; # Interactive
                settings = {
                  allowDiscards = true;
                  keyFile = "/tmp/secret.key";
                };
                #additionalKeyFiles = [ "/tmp/additionalSecret.key" ];
                content = {
                  type = "btrfs";
                  extraArgs = [ "-f" ];
                  subvolumes = {
                    "/root" = {
                      mountpoint = "/";
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                    "/home" = {
                      mountpoint = "/home";
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                    "/nix" = {
                      mountpoint = "/nix";
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };

                    "/var-lib-libvirt-images" = {
                      mountpoint = "/var/lib/libvirt/images";
                      mountOptions = [
                        "nodatacow"
                        "noatime"
                      ];
                    };

                    "/swap" = {
                      mountpoint = "/.swapvol";
                      swap.swapfile.size = "8G";
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
