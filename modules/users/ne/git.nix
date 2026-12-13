{ den, ... }:
{
  den.aspects.ne = {
    includes = [ den.aspects.git ];

    homeManager.programs.git = {
      signing = {
        format = "ssh";
        key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDul1CyPupXyjX+YEoh5y49GxpJr2VLQ1dsn1JB5Qk2c";
        signByDefault = true;
      };

      settings.user = {
        name = "Rumrobot";
        email = "46647057+Rumrobot@users.noreply.github.com";
      };
    };
  };
}
