{
  den.schema.host =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (lib) mkOption types;

      enabled = lib.filterAttrs (_: d: d.enable) config.displays;
      primaries = lib.attrNames (lib.filterAttrs (_: d: d.primary) enabled);
    in
    {
      options = {
        displays = mkOption {
          description = "Displays keyed by connector (e.g. DP-1).";
          default = { };
          type = types.attrsOf (
            types.submodule (
              { name, ... }: {
                options = {
                  enable = mkOption {
                    type = types.bool;
                    default = true;
                  };
                  connector = mkOption {
                    type = types.str;
                    default = name;
                    readOnly = true;
                  };
                  model = mkOption {
                    description = "Make/model/serial.";
                    type = types.nullOr types.str;
                    default = null;
                  };
                  primary = mkOption {
                    type = types.bool;
                    default = lib.length (lib.attrNames enabled) == 1;
                  };
                  touchscreen = mkOption {
                    type = types.bool;
                    default = false;
                  };
                  width = mkOption {
                    type = types.int;
                    default = 1920;
                  };
                  height = mkOption {
                    type = types.int;
                    default = 1080;
                  };
                  refresh = mkOption {
                    type = types.number;
                    default = 60;
                  };
                  scale = mkOption {
                    type = types.number;
                    default = 1.0;
                  };
                  x = mkOption {
                    type = types.int;
                    default = 0;
                  };
                  y = mkOption {
                    type = types.int;
                    default = 0;
                  };
                  vrr = mkOption {
                    type = types.bool;
                    default = false;
                  };
                };
              }
            )
          );
        };

        enabledDisplays = mkOption {
          readOnly = true;
          type = types.attrsOf types.raw;
          default = enabled;
        };

        primaryDisplay = mkOption {
          readOnly = true;
          type = types.nullOr types.raw;
          default =
            if enabled == { } then
              null
            else if lib.length primaries == 1 then
              enabled.${lib.head primaries}
            else
              throw "displays: need exactly one primary display, got [${lib.concatStringsSep ", " primaries}]";
        };
      };
    };
}
