{ den, ... }: {
  den.aspects.ne = {
    includes = [
      den.batteries.primary-user
      den.batteries.host-aspects
      (den.batteries.user-shell "zsh")
    ];

    user = {
      # TODO: hashedPasswordFile = ...;
      initialPassword = "ne";
      extraGroups = [ "dialout" ];
    };
  };
}
