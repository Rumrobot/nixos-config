{ den, ... }:
let
  hostName = "NVM-NE";
  system = "x86_64-linux";
in
{
  den.hosts.${system}.${hostName}.users.ne = { };

  den.aspects.${hostName} = {
    includes = with den.aspects; [
      system-type.desktop
      feature.dev
    ];

    nixos.system.stateVersion = "25.05";
    provides.to-users.homeManager.home.stateVersion = "25.05";
  };
}
