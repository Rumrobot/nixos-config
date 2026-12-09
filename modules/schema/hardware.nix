{
  den.schema.host =
    { lib, ... }:
    let
      inherit (lib) mkOption types;
    in
    {
      options.hardware = {
        platform = mkOption {
          description = "Physical form factor.";
          type = types.enum [
            "desktop"
            "laptop"
            "server"
            "vm"
          ];
        };

        uefi = mkOption {
          description = "Whether the host boots via UEFI (false: legacy BIOS).";
          type = types.bool;
          default = true;
        };

        cpu = {
          vendor = mkOption {
            description = "CPU vendor, for microcode and kernel modules. null: no auto config.";
            type = types.nullOr (
              types.enum [
                "amd"
                "intel"
              ]
            );
            default = null;
          };
          cores = mkOption {
            description = "Physical CPU cores.";
            type = types.nullOr types.ints.positive;
            default = null;
          };
        };

        gpu.vendor = mkOption {
          description = "GPU vendor, for drivers and kernel modules. null: no auto config.";
          type = types.nullOr (
            types.enum [
              "amd"
              "intel"
              "nvidia"
            ]
          );
          default = null;
        };
      };
    };
}
