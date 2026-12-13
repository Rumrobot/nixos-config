{ den, ... }:
{
  den.aspects.feature.dev.includes = with den.aspects; [
    gh
    direnv
  ];
}
