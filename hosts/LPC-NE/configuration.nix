{
  delib,
  pkgs,
  homeManagerUser,
  ...
}:
delib.host {
  name = "LPC-NE";

  rice = "niri";
  type = "desktop";
  features = [
    "wireless"
    "development"
    "hacking"
    "gaming"
    "vr"
  ];

  displays = [
    {
      name = "ASUSTek COMPUTER INC VG27A M9LMQS085761";
      portName = "DP-2";
      primary = true;
      refreshRate = 164.999;
      width = 2560;
      height = 1440;
      x = 0;
      y = 0;
    }
    {
      name = "Samsung Electric Company S24R65x H4TN100177";
      portName = "HDMI-A-2";
      refreshRate = 74.973;
      width = 1920;
      height = 1080;
      x = -1920;
      y = 180;
    }
  ];

  myconfig = {
    overlays.nix-cachyos-kernel.enable = true;

    boot = {
      loader = "grub";
      windows = {
        enable = true;
        boot-drive = "FS2";
      };
    };
    hardware.logitech-g502.enable = true;

    services = {
      greetd.enable = false;
      noctalia-greeter.enable = true;
      kdeconnect.enable = true;
    };

    features = {
      podman.enable = true;
      llm.enable = true;
    };

    programs = {
      cli = {
        zsh = {
          enable = true;
          default = true;
        };
      };

      # DTU
      dtu.enable = true;

      desktop = {
        wootility.enable = true;
        coolercontrol.enable = true;
        plezy.enable = true;
        slicers.bambu-studio.enable = true;

        negpy.enable = true; # TODO: media editor feature or photo AND video editor features
        digikam.enable = true;
      };

      development = {
        godot.enable = true;
      };

      gaming = {
        elitedangerous.enable = true;
        wivrn.enable = true;
      };
    };
  };

  nixos = {
    hardware.enableRedistributableFirmware = true;

    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-x86_64-v3;

    # mbwol
    boot.loader.grub.extraConfig = ''
      insmod net
      insmod efinet
      insmod tftp
      if net_bootp; then
        source (tftp,192.168.1.233)/config
      fi
    '';

    services.upower.enable = true;

    # Printing and scanning
    services.printing.enable = true;
    hardware.sane.enable = true;
    hardware.sane.extraBackends = [pkgs.hplipWithPlugin];
    users.users.${homeManagerUser}.extraGroups = ["scanner" "lp"];

    networking = {
      networkmanager.enable = true;

      # Wake-on-Lan
      interfaces.enp5s0.wakeOnLan.enable = true;
      firewall.allowedUDPPorts = [9];
    };

    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="7392", ATTR{idProduct}=="c611", ATTR{power/control}="on"
    '';
  };
}
