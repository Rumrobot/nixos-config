{
  delib,
  pkgs,
  lib,
  config,
  host,
  ...
}: let
  nvidia = config.hardware.nvidia.enabled;
in
  delib.module {
    name = "programs.gaming.wivrn";

    options = delib.singleEnableOption host.vrFeatured;

    nixos.ifEnabled = {
      services.wivrn = {
        enable = true;
        package =
          if nvidia
          then pkgs.wivrn.override {cudaSupport = true;}
          else pkgs.wivrn;
        openFirewall = true;
        steam.importOXRRuntimes = true;
        highPriority = true;
        autoStart = true;

        config = {
          enable = true;
          json.encoder = {
            encoder =
              if nvidia
              then "nvenc"
              else "vaapi";
            codec = "h264";
          };
        };
      };

      # Make sure NVENC uses P0 mode https://github.com/WiVRn/WiVRn/blob/master/docs/nvenc.md
      environment.etc."nvidia/nvidia-application-profiles-rc.d/wivrn.json" = lib.mkIf nvidia {
        text = builtins.toJSON {
          profiles = [
            {
              name = "WiVRnServer";
              settings = [
                {
                  key = "0x166c5e";
                  value = 0;
                }
              ];
            }
          ];
          rules = [
            {
              pattern = {
                feature = "procname";
                matches = ".wivrn-server-wrapped"; # wrapped binary on nix
              };
              profile = "WiVRnServer";
            }
          ];
        };
      };
    };
  }
