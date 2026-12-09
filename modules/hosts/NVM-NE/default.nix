{ den, ... }:
let
  hostName = "NVM-NE";
  system = "x86_64-linux";
in
{
  den.hosts.${system}.${hostName}.users.ne = { };

  den.aspects.${hostName} = {
    includes = with den.aspects; [
      system-type.basic
    ];

    nixos.system.stateVersion = "25.05";
    homeManager.home.stateVersion = "25.05";
  };
}
