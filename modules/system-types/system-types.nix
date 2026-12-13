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
      cli-tools
      btop
      fastfetch
    ];

    desktop.includes = with den.aspects; [
      system-type.basic
      bluetooth
      audio
      audio.gui

      xdg
      gnome-keyring
    ];

    server.includes = with den.aspects; [
      system-type.basic

      ssh.server
      direnv
    ];
  };
}
