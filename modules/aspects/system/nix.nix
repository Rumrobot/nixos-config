{
  den.aspects.nix = {
    nixos =
      {
        pkgs,
        lib,
        ...
      }:
      {
        nixpkgs.config.allowUnfree = true;
        environment.variables.NIXPKGS_ALLOW_UNFREE = 1;

        nix.settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          trusted-users = [
            "root"
            "@wheel"
          ];

          fallback = true;
          connect-timeout = 2;
          warn-dirty = false;

          substituters = [
            "https://cache.nixos.org/"
            "https://nix-community.cachix.org"
          ];
          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          ];
        };
      };
  };
}
