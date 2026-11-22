let
  hostName = "neo";
in
{
  den.aspects."${hostName}_hardware" = {
    nixos =
      {
        pkgs,
        config,
        lib,
        modulesPath,
        ...
      }:
      {
        imports = [
          (modulesPath + "/installer/scan/not-detected.nix")
        ];

        boot.initrd.availableKernelModules = [
          "xhci_pci"
          "ahci"
          "nvme"
          "usb_storage"
          "sd_mod"
        ];
        boot.initrd.kernelModules = [ ];
        boot.kernelModules = [ "kvm-intel" ];
        boot.extraModulePackages = [ ];

        fileSystems."/" = {
          device = "/dev/disk/by-uuid/85143699-5554-45c0-8306-029e15567717";
          fsType = "ext4";
        };

        fileSystems."/boot" = {
          device = "/dev/disk/by-uuid/B357-4A30";
          fsType = "vfat";
          options = [
            "fmask=0077"
            "dmask=0077"
          ];
        };

        fileSystems."/mnt/Storage" = {
          device = "/dev/disk/by-uuid/2f923819-49c2-44f5-9263-40aa1d535fb4";
          fsType = "ext4";
          options = [
            "defaults"
            "nofail"
          ];
        };

        swapDevices = [ ];

        nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
        hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
        hardware.graphics.extraPackages = with pkgs; [
          intel-media-driver
        ];
      };
  };
}
