{
  hostname,
  lib,
  ...
}:
let
  ls = lib.filesystem.listFilesRecursive;
  primary-disk = "/dev/disk/by-path/pci-0000:00:05.0-scsi-0:0:0:0";
in
{
  imports = [
    ./disko.nix
    ./hardware.nix
    ../../modules/options/komari-agent.nix
    ../../modules/options/xl.nix
  ]
  ++ ls ../../modules/private/${hostname}
  ++ ls ../../modules/shared;

  boot.kernelParams = [
    "zfs.zfs_arc_max=1073741824" # 1GB
  ];
  boot.loader.limine.biosDevice = primary-disk;
  disko.devices.disk.main.device = primary-disk;
  networking.hostId = "336f175e";
  system.stateVersion = "27.05";
  zramSwap.enable = true;
}
