{ den, ... }: {
  den.aspects.system-type = {
    basic.includes = with den.aspects; [
      nix
      nh
      locale
      networking

      git
      ssh
      zsh
      zoxide
    ];

    desktop.includes = with den.aspects; [
      system-type.basic

      audio
      audio.gui
    ];
  };
}
