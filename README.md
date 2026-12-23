# My dotfiles

**OS:** macOS 27, managed with [nix-darwin](https://github.com/nix-darwin/nix-darwin) and [home-manager](https://github.com/nix-community/home-manager)

**Editor:** [Zed](#editor)

**Terminal:** [Ghostty](https://ghostty.org/) ([config](modules/programs/ghostty.nix))

**Shell:** [fish](https://fishshell.com/) ([config](modules/programs/fish.nix))

## Layout

[The Mac profile](modules/darwin/default.nix) loads macOS settings through nix-darwin and program settings through Home Manager for `olek`. Modules load automatically. To change the Dock layout, edit [dock.nix](modules/darwin/dock.nix).

- [flake.nix](flake.nix) connects the inputs and host.
- [user.nix](modules/darwin/user.nix) sets up the macOS account and login shell, [nix.nix](modules/darwin/nix.nix) configures Nix.
- [modules/darwin](modules/darwin) manages macOS preferences, fonts, packages and [Homebrew](modules/darwin/homebrew.nix).
- [modules/programs](modules/programs) pairs each app with its settings.
- [lib](lib) contains module discovery and [writable JSON merging](lib/mergeJson.nix).
- [Shared instructions](assets/global-instructions.md) apply to Claude Code, Codex and OpenCode.

## Adding a program

1. Add GUI casks to [homebrew.nix](modules/darwin/homebrew.nix).
2. For user settings, create `modules/programs/name.nix` or `modules/programs/name/default.nix` with its supporting files. Use native Home Manager options as in [Ghostty](modules/programs/ghostty.nix).
3. Add new files to Git so the flake sees them. [Module discovery](lib/listModules.nix) loads each registered directory one level deep.
4. Review the resulting cask list before switching.

```bash
nix eval --json .#darwinConfigurations.olek.config.homebrew.casks --apply 'map (c: c.name)'
```

GUI apps are Homebrew casks, and CLI tools come from nixpkgs (except a few Homebrew-managed ones in `homebrew.nix`), never both. Homebrew is handled by [nix-homebrew](https://github.com/zhaofengli/nix-homebrew) with the taps pinned in `flake.lock`.

## Apple Music on Discord

I use [Apple Music Discord RPC](https://github.com/martwypoeta/apple-music-discord-rpc) to show what I’m listening to on my Discord profile, including the artist, album artwork and playback progress!

[Home Manager](modules/programs/apple-music-discord-rpc.nix) runs it at login as a per-user launchd agent using the same Node.js 24 installed for development. [flake.lock](flake.lock) pins the source directly from GitHub.

To share playback, open the Discord desktop app, enable activity sharing and play a song in Music. Allow access to Music if macOS asks for Automation permission.

## Terminal

- [Ghostty](https://ghostty.org/) ([config](modules/programs/ghostty.nix))
- [fish](https://fishshell.com/) ([config](modules/programs/fish.nix))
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
> Homebrew cleanup uses `zap`. Removing a cask from `homebrew.nix` can uninstall the app and delete its data on the next switch. Declare apps in the repo before rebuilding.

## License

The config is [MIT](LICENSE), except for the font below.

### Font license

[`InputMono-Regular.ttf`](assets/fonts/InputMono-Regular.ttf) is [Input](https://input.djr.com/) by David Jonathan Ross and The Font Bureau. I downloaded it from their website for personal use. It is **not** covered by the MIT license and it is not free for commercial use. If you want to use it, get your own copy and read their [license](https://input.djr.com/license) first.

## Disclaimer

This setup is very specific to me (my name, my machine, my keys), so it probably won't work for you as is. Take whatever is useful, but read before you switch.
