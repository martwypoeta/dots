# My dotfiles

**OS:** macOS 27, managed with [nix-darwin](https://github.com/nix-darwin/nix-darwin) and [home-manager](https://github.com/nix-community/home-manager)

**Editor:** [Zed](#editor)

**Terminal:** [Ghostty](https://ghostty.org/) ([config](modules/programs/ghostty.nix))

**Shell:** [fish](https://fishshell.com/) ([config](modules/programs/terminal/fish.nix))

## Layout

[The Mac profile](hosts/olek/default.nix) lists the features enabled for `#olek`. To change the Dock layout, edit [dock.nix](modules/darwin/dock.nix). To stop managing the Dock, remove `dock.enable = true;` from the profile. macOS can retain preferences written by earlier builds.

- [flake.nix](flake.nix) connects the inputs, common profiles and host.
- [hosts/common](hosts/common) sets up Home Manager, the macOS account and Nix.
- [modules/darwin](modules/darwin) manages macOS preferences, fonts, packages and [Homebrew](modules/darwin/homebrew.nix).
- [modules/programs](modules/programs) pairs each app with its settings. [Terminal modules](modules/programs/terminal) cover fish, Starship and zoxide.
- [modules/home](modules/home) provides Home Manager helpers such as [writable JSON merging](modules/home/merge-json.nix).
- [Shared instructions](shared/global-instructions.md) apply to Claude Code, Codex and OpenCode.

## Adding a program

For a GUI app with no managed settings, add its cask to [homebrew.nix](modules/darwin/homebrew.nix). For an app with settings, follow these steps.

1. Follow [Ghostty](modules/programs/ghostty.nix). Create `modules/programs/name.nix` or `modules/programs/name/default.nix` with its supporting files.
2. Declare `options.olek.programs.name.enable` with `lib.mkEnableOption`. Put the Homebrew cask and any Home Manager settings under the same `lib.mkIf`.
3. Set `name.enable = true;` under `olek.programs` in [the host](hosts/olek/default.nix). Add new files to Git so the flake sees them. [Module discovery](lib/listModules.nix) loads each registered directory one level deep.
4. Review the resulting cask list before switching.

```bash
nix eval --json .#darwinConfigurations.olek.config.homebrew.casks --apply 'map (c: c.name)'
```

GUI apps are Homebrew casks, and CLI tools come from nixpkgs (except a few Homebrew-managed ones in `homebrew.nix`), never both. Homebrew is handled by [nix-homebrew](https://github.com/zhaofengli/nix-homebrew) with the taps pinned in `flake.lock`.

## Terminal

- [Ghostty](https://ghostty.org/) ([config](modules/programs/ghostty.nix))
- [fish](https://fishshell.com/) ([config](modules/programs/terminal/fish.nix))
- [Starship](https://starship.rs/), no nerd font needed
- [zoxide](https://github.com/ajeetdsouza/zoxide), `cd` is aliased to `z`
- [fastfetch](https://github.com/fastfetch-cli/fastfetch)
- [Claude Code](https://github.com/anthropics/claude-code) and Claude Desktop ([config](modules/programs/claude-code))
- [git](modules/programs/git.nix) and [gpg](modules/programs/gpg) with pinentry-mac
- node 24, pnpm and uv for JavaScript and Python

## Editor

[Zed](https://zed.dev/) ([config](modules/programs/zed)). Settings are merged from the repo and extensions are auto-installed via `auto_install_extensions`.

- Theme: [Vitesse Theme Refined](https://github.com/colinlienard/zed-vitesse-theme-refined) (`Vitesse Refined Dark Soft` / `Light Soft`)
- Icons: Catppuccin Icons (`Catppuccin Mocha` / `Latte`)
- Font: Input Mono (see [Font license](#font-license))
- Extensions: `nix`, `astro`, `vue`

## Installing

Setting up a fresh mac is four steps, see [INSTALL.md](INSTALL.md).

## Daily use

| what | command |
| :-- | :-- |
| rebuild | `sudo darwin-rebuild switch --flake ~/Code/dots#olek` |
| update everything | `nix flake update --flake ~/Code/dots`, then rebuild |
| format | `cd ~/Code/dots && nix fmt .` |
| clean up | `sudo nix-collect-garbage -d` |

`nix fmt .` runs [alejandra](https://github.com/kamadorueda/alejandra), the formatter set in the flake, over every `.nix` file.

> [!NOTE]
> In-app updaters are off wherever possible. Updates go through the flake, so nixpkgs, formulae and casks all bump together on the next rebuild.

> [!WARNING]
> Homebrew cleanup uses `zap`. Disabling an app module removes its cask from the generated Brewfile. The next switch can uninstall the app and delete its data. Declare apps in the repo before rebuilding.

## License

The config is [MIT](LICENSE), except for the font below.

### Font license

[`InputMono-Regular.ttf`](modules/darwin/fonts/InputMono-Regular.ttf) is [Input](https://input.djr.com/) by David Jonathan Ross and The Font Bureau. I downloaded it from their website for personal use. It is **not** covered by the MIT license and it is not free for commercial use. If you want to use it, get your own copy and read their [license](https://input.djr.com/license) first.

## Disclaimer

This setup is very specific to me (my name, my machine, my keys), so it probably won't work for you as is. Take whatever is useful, but read before you switch.
