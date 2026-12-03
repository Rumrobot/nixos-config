{
  delib,
  inputs,
  pkgs,
  host,
  ...
}: let
  display = builtins.head (builtins.filter (d: d.primary) host.displays);

  nixos-chase =
    inputs.nix-packages.packages.${pkgs.stdenv.hostPlatform.system}.plymouth-nixos-chase-glitch;
in
  delib.rice {
    name = "niri";

    nixos = {
      boot.plymouth = {
        enable = true;
        theme = "nixos-chase-glitch"; # or "nixos-chase"
        themePackages = [
          (nixos-chase.override {
            settings = {
              glitch = 2;
              height = builtins.ceil (0.37 * display.height);
            };
          })
        ];
      };
      boot.kernelParams = [
        "quiet"
        "splash"
        "plymouth.use-simpledrm"
      ];
      boot.consoleLogLevel = 0;
    };
  }
