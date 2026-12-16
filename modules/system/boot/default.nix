{
  den.aspects.boot = {
    nixos = _: {
      boot = {
        loader = {
          grub = {
            enable = true;
            device = "nodev";
            efiSupport = true;
            useOSProber = false;
            configurationLimit = 4;
          };

          efi = {
            canTouchEfiVariables = true;
          };
        };
        plymouth.enable = true;
        kernelParams = [
          "quiet"
          "nowatchdog"
          "loglevel=3"
          "udev.log_level=3"
          "rd.udev.log_level=3"
          "systemd.show_status=auto"
          "rd.systemd.show_status=auto"
        ];
        # WARN Not used no more!
        # initrd.verbose = false;
        consoleLogLevel = 0;
      };
    };
  };
}
