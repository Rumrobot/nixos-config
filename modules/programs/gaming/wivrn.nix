{
  delib,
  inputs,
  pkgs,
  lib,
  config,
  host,
  ...
}: let
  nvidia = config.hardware.nvidia.enabled;

  wivrn = inputs.wivrn.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
  delib.module {
    name = "programs.gaming.wivrn";

    options = delib.singleEnableOption host.vrFeatured;

    nixos.ifEnabled = {
      services.wivrn = {
        enable = true;
        package = wivrn.override {
          cudaSupport = nvidia;
        };
        openFirewall = true;
        steam.importOXRRuntimes = true;
        highPriority = true;
        autoStart = true;

        monadoEnvironment = {
          # https://vronlinux.org/docs/distros/nixos/#monado
          U_PACING_APP_MIN_MARGIN_MS = "5";
        };

        config = {
          enable = true;
          json = {
            encoder = {
              encoder = "vulkan";
              codec = "h264";
            };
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
