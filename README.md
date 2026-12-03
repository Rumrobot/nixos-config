# Rumrobot's nixos-config
Inspiration:
- https://github.com/yunfachi/nix-config
- https://github.com/mzonski/nixos-config

This [NixOS](https://nixos.org/) configuration uses [den](https://github.com/denful/den).

## Usage

```console
# default action is build
nix run .#igloo

# pass any other nh action
nix run .#igloo -- switch
```

### Updating

```console
# flake.nix
nix run .#write-flake

# flake inputs
nix flake update
```

## Testing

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
    - new nix file in nixos-config template with name completion from path
    - general delib templates
        - singleEnable and manual enable delib templates
    - fix: "Request textDocument/documentSymbol failed" and "Request textDocument/formatting failed"
- llm
    - fix AGENTS.md
        - doesn't use agents for planning
        - doesn't research the project enough
