{
  den.aspects.systemd-boot = {
    nixos = { host, ... }: {
      boot = {
        consoleLogLevel = 0;
        loader = {
          timeout = 10;
          efi.canTouchEfiVariables = host.hardware.uefi;
          systemd-boot = {
            enable = true;
            configurationLimit = 10;
            consoleMode = "max";
          };
        };
      };
    };

    windows =
      {
        efiDeviceHandle ? "FS0",
        ...
      }:
      {
        nixos.boot.loader.systemd-boot = {
          windows.windows = {
            title = "Windows";
            inherit efiDeviceHandle;
            sortKey = "y_windows";
          };
          edk2-uefi-shell = {
            enable = true;
            sortKey = "z_edk2";
          };
        };
      };
  };
}
