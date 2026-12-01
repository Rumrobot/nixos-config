{
  delib,
  host,
  pkgs,
  inputs,
  lib,
  ...
}:
delib.module {
  name = "programs.gaming.steam";

  options = delib.singleEnableOption host.gamingFeatured;

  nixos.ifEnabled = {
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      extraCompatPackages = [pkgs.proton-ge-bin];
      extraPackages = [pkgs.mangohud];
    };

    programs.gamescope.enable = true;

    boot.kernelModules = ["ntsync"];
  };

  home.ifEnabled = {myconfig, ...}: {
    imports = [inputs.steam-config-nix.homeModules.default];

    programs.steam.config = {
      enable = true;

      apps = {
        "620980" = {
          name = "Beat Saber";
          env.DXVK_CONFIG = "dxgi.syncInterval = 0";
        };

        "526870" = {
          name = "Satisfactory";
          env = {
            PROTON_ENABLE_WAYLAND =
              if myconfig.gui.wayland.enable
              then 1
              else 0;
          };
        };
      };
    };

    programs.niri.settings = lib.mkIf myconfig.gui.niri.enable {
      window-rules = [
        {
          matches = [
            {
              app-id = "steam";
              title = ''^notificationtoasts_\d+_desktop$'';
            }
          ];
          default-floating-position = {
            x = 10;
            y = 10;
            relative-to = "bottom-right";
          };
        }
      ];
    };
  };
}
