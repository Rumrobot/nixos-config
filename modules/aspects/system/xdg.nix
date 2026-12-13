{
  den.aspects.xdg.homeManager =
    { config, ... }:
    let
      home = path: "${config.home.homeDirectory}/${path}";
      media = category: home "media/${category}";
      files = category: home "files/${category}";
    in
    {
      xdg = {
        enable = true;
        mimeApps.enable = true;

        userDirs = {
          enable = true;
          createDirectories = true;
          setSessionVariables = false;

          download = home "downloads";
          pictures = media "pictures";
          videos = media "videos";
          music = media "music";
          documents = files "documents";
          desktop = files "desktop";
          publicShare = files "publicshare";
          templates = files "templates";
        };
      };
    };
}
