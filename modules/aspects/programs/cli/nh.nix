{
  den.aspects.nh.homeManager =
    { config, pkgs, ... }:
    {
      programs.nh = {
        enable = true;
        flake = "${config.home.homeDirectory}/nixos-config";

        clean = {
          enable = true;
          extraArgs = "--keep-since 14d --keep 5";
        };
      };
    };
}
