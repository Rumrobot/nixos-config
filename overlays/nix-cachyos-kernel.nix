{
  inputs,
  delib,
  ...
}:
delib.overlayModule {
  name = "nix-cachyos-kernel";

  enabled = false;

  overlay = inputs.nix-cachyos-kernel.overlays.pinned;
}
