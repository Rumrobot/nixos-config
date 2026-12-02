{
  delib,
  lib,
  ...
}:
delib.host {
  name = "NVM-NE";

  rice = "niri";
  type = "desktop";

  features = [
    "vm"
  ];

  displays = [
    {
      name = "Virtual-1";
      portName = "Virtual-1";
      primary = true;
    }
  ];

  # nix run .#nixosConfigurations.NVM-NE.config.system.build.vm
  nixos.virtualisation.vmVariant = {
    # enabled in locale.nix, qemu-vm.nix uses host clock
    services.timesyncd.enable = lib.mkForce false;

    virtualisation.memorySize = 8192;
    virtualisation.cores = 4;
    virtualisation.qemu.options = [
      "-vga none"
      "-device virtio-vga-gl"
      "-display gtk,gl=on"
    ];
  };
}
