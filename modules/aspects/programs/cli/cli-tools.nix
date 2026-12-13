{
  den.aspects.cli-tools.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        gnumake
        coreutils-full
        unzip
        p7zip
        squashfsTools
        openssl

        curl
        wget
        lsof
        usbutils

        nano
        screen
        tmux

        exiftool
      ];
    };
}
