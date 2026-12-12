{
  delib,
  config,
  lib,
  ...
}:
delib.module {
  name = "programs.desktop.coolercontrol";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {myconfig, ...}: {
    programs.coolercontrol.enable = true;

    boot.extraModprobeConfig = ''
      options it87 ignore_resource_conflict=1
    '';
    boot.extraModulePackages = lib.optional (!myconfig.overlays.nix-cachyos-kernel.enable) config.boot.kernelPackages.it87;
    boot.kernelModules = ["it87"];
  };
}
