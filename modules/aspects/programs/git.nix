{
  den.aspects.git = {
    nixos.programs.git.enable = true;

    homeManager = {
      programs.git = {
        enable = true;
        lfs.enable = true;

        settings.init.defaultBranch = "main";
      };

      programs.zsh.oh-my-zsh.plugins = [ "git" ];
    };
  };
}
