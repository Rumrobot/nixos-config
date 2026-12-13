{
  den.aspects.zoxide.homeManager = { config, ... }: {
    programs.zoxide = {
      enable = true;
      options = [ "--cmd cd" ];
    };
  };
}
