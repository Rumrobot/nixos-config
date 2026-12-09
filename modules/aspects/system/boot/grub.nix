{
  den.aspects.grub = {
    nixos =
      {
        host,
        lib,
        ...
      }:
      {
        boot = {
          consoleLogLevel = 0;
          loader = {
            timeout = 10;
            efi.canTouchEfiVariables = host.hardware.uefi;
            grub = {
              enable = true;
              efiSupport = host.hardware.uefi;
              device = lib.mkIf host.hardware.uefi (lib.mkDefault "nodev");
              configurationLimit = 10;
            };
          };
        };
      };

    windows.nixos.boot.loader.grub.useOSProber = true;
  };
}
