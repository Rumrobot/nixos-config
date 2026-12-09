{ inputs, ... }: {
  den.aspects.NVM-NE.nixos = { lib, ... }: {
    virtualisation.vmVariant = {
      # locale enables timesyncd, qemu-vm uses the host clock
      services.timesyncd.enable = lib.mkForce false;
      virtualisation = {
        memorySize = 8192;
        cores = 4;
        qemu.options = [
          "-vga none"
          "-device virtio-vga-gl"
          "-display gtk,gl=on"
        ];
      };
    };
  };

  perSystem = { pkgs, ... }: {
    packages.vm = pkgs.writeShellApplication {
      name = "vm";
      text =
        let
          host = inputs.self.nixosConfigurations.NVM-NE.config;
        in
        ''
          ${host.system.build.vm}/bin/run-${host.networking.hostName}-vm "$@"
        '';
    };
  };
}
