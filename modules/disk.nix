{ config, pkgs, ... }:

{
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.fstrim.enable = true;

  fileSystems."/".options = [ "noatime" ];

  fileSystems."/mnt/fedora" = {
    device = "/dev/disk/by-uuid/66271bdb-4b3e-4a88-8093-c309a155b8be";
    fsType = "btrfs";
    options = [ "defaults" "nofail" "x-gvfs-show" "noatime" ];
  };

  fileSystems."/mnt/data1" = {
    device = "/dev/disk/by-uuid/05f970c5-9eda-48c6-b29a-38850eece9a8";
    fsType = "ext4";
    options = [ "defaults" "nofail" "x-gvfs-show" ];
  };

  fileSystems."/mnt/data2" = {
    device = "/dev/disk/by-uuid/9ecf3105-2f63-490b-b1b5-655d22b5b5fb";
    fsType = "ext4";
    options = [ "defaults" "nofail" "x-gvfs-show" ];
  };
}
