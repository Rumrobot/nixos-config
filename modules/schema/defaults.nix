{ den, ... }: {
  flake.den = den;

  systems = [ "x86_64-linux" ];

  den.migrations.user-host-content.acknowledged = true;

  den.default.includes = with den.batteries; [
    hostname
    define-user
  ];

  den.schema.host.includes = [ den.batteries.user-aspects ];

  den.schema.hm-host.includes = [ den.aspects.home-manager ];

  den.schema.user =
    {
      user,
      lib,
      ...
    }:
    {
      config.classes = lib.mkDefault [ "homeManager" ];

      options.assets = lib.mkOption {
        type = lib.types.path;
        default = ../users + "/${user.userName}/assets";
      };
    };
}
