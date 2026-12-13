{
  den.aspects.zsh.homeManager =
    { config, ... }:
    {
      programs.zsh = {
        enable = true;
        dotDir = "${config.xdg.configHome}/zsh";

        syntaxHighlighting.enable = true;
        oh-my-zsh.enable = true;
      };
    };
}
