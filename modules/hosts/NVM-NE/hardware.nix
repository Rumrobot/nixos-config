let
  hostName = "NVM-NE";
  system = "x86_64-linux";
in
{
  den.hosts.${system}.${hostName} = {
    hardware.platform = "vm";

    displays.Virtual-1 = { };
  };
}
