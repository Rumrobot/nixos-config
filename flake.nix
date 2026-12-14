{
  description = "Modular NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    denix = {
      url = "github:yunfachi/denix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    steam-config-nix.url = "github:different-name/steam-config-nix";
    steam-config-nix.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    # Do not override its nixpkgs input, otherwise there can be mismatch between
    # patches and kernel version
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    awww.url = "git+https://codeberg.org/LGFae/awww";

    stylix.url = "github:nix-community/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";

    matugen.url = "github:/InioX/Matugen";

    silentSDDM.url = "github:uiriansan/SilentSDDM";
    silentSDDM.inputs.nixpkgs.follows = "nixpkgs";

    nix-packages.url = "github:DanielTallon/nix-packages";

    niri-flake.url = "github:epireyn/niri-flake";

    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    # noctalia.inputs.nixpkgs.follows = "nixpkgs";

    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
    noctalia-greeter.inputs.nixpkgs.follows = "nixpkgs";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.7.0";

    vicinae.url = "github:vicinaehq/vicinae";

    # IMPORTANT: we're using "libgbm" and is only available in unstable so ensure
    # to have it up-to-date or simply don't specify the nixpkgs input
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";

    betterfox.url = "github:yokoffing/Betterfox";
    betterfox.flake = false;

    _1password-shell-plugins.url = "github:1Password/shell-plugins";

    nvf.url = "github:notashelf/nvf";

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    negpy.url = "github:marcinz606/NegPy";
    negpy.inputs.nixpkgs.follows = "nixpkgs";

    spotifast.url = "github:crmne/spotifast";
    spotifast.inputs.nixpkgs.follows = "nixpkgs";
    # sonora.url = "github:sonorahq/sonora";

    nix-xilinx.url = "github:MIT-OpenCompute/xilinx-flake";
    nix-xilinx.inputs.nixpkgs.follows = "nixpkgs";

    wivrn.url = "github:WiVRn/WiVRn/v26.11";
    wivrn.inputs.nixpkgs.follows = "nixpkgs";

    encore.url = "github:Rumrobot/encore/feat/nix-flake";
    encore.inputs.nixpkgs.follows = "nixpkgs";

    elegoo-slicer.url = "github:Rumrobot/ElegooSlicer-flake";
    flash-studio.url = "github:Rumrobot/FlashStudioDesktop-flake";

    # Local project
    # wallpaper-daemon.url = "path:/home/ne/Github/wallpaper-daemon";
  };

  outputs = inputs @ {
    denix,
    nixpkgs,
    nixpkgs-stable,
    ...
  }: let
    mkConfigurations = moduleSystem: let
      homeManagerUser = "ne";
      assetsPath = "${inputs.self}/assets";
    in
      denix.lib.configurations {
        inherit moduleSystem homeManagerUser;

        paths = [
          ./hosts
          ./modules
          ./rices
          ./overlays
        ];

        extensions = import ./extensions {delib = denix.lib;};

        specialArgs = {
          inherit
            inputs
            moduleSystem
            homeManagerUser
            assetsPath
            ;
        };
      };
  in let
    systems = nixpkgs.lib.systems.flakeExposed;
  in {
    nixosConfigurations = mkConfigurations "nixos";
    homeConfigurations = mkConfigurations "home";
    formatter = nixpkgs.lib.genAttrs systems (system: nixpkgs.legacyPackages.${system}.alejandra);
  };
}
