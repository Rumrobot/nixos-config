{
  delib,
  pkgs,
  lib,
  ...
}: let
  shared.nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        "@wheel"
      ];
      fallback = true;
      download-attempts = 1;
      connect-timeout = 2;
      warn-dirty = false;
      substituters = [
        "https://cache.nixos-cuda.org"
        "https://nix-community.cachix.org"
        "https://cache.nixos.org/"

        # TODO: setup own cache builder, and remove these
        "https://cache.lantian.pub/lantian"
        "https://vicinae.cachix.org"
        "https://noctalia.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="

        "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
  mkConfig = extras: lib.recursiveUpdate shared extras;
in
  delib.module {
    name = "nix";

    nixos.always = mkConfig {
      nix.package = lib.mkForce pkgs.nixVersions.stable;
    };
    home.always = mkConfig {
      nix.package = lib.mkDefault pkgs.nixVersions.stable;
    };
  }
