{ den, ... }: {
  den.aspects.system-type = {
    basic.includes = with den.aspects; [
      nix
      locale
    ];
  };
}
