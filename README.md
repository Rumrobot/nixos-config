# Rumrobot's nixos-config

My [NixOS](https://nixos.org/) configuration, built with [den](https://github.com/denful/den). It previously used [Denix](https://github.com/yunfachi/denix).

## Inspiration

Much of the groundwork comes from these Denix configs:

- https://github.com/yunfachi/nix-config
- https://github.com/mzonski/nixos-config

The current den structure is heavily inspired by:

- https://github.com/Gwenodai/nixos
- https://tangled.org/quasigod.xyz/nixconfig

## Usage

```console
# build a host (default nh action)
nix run .#NVM-NE

# pass any other nh action
nix run .#NVM-NE -- switch
```

### Updating

```console
# regenerate flake.nix
nix run .#write-flake

# update flake inputs
nix flake update
```

### Testing

Boot the NVM-NE config in a QEMU VM:

```console
nix run .#vm
```

## TODO

- VPN + noctalia plugin
- syncthing
    - opnix device uuid's setup
    - folder setup
- fastfetch terminal setup + default terminal options
- Niri: auto maximize certain apps like pycharm
- Startup helper + startup apps
- Star citizen
- opnix + .npmrc github PAT
    - 1password cli only option that opnix can enable
- vscode settings
    - auto fetch nix options (also for neovim)
    - enable plugins (svelte, ...)
    - nix formatter fix
    - auto suggestions inconsistency
    - general den templates
        - new nix file in nixos-config template with name completion from path
    - fix: "Request textDocument/documentSymbol failed" and "Request textDocument/formatting failed"
- llm
    - fix AGENTS.md
        - doesn't use agents for planning
        - doesn't research the project enough
