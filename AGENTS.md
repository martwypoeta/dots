# AGENTS.md

Conventions for editing this macOS `nix-darwin` + `home-manager` repository.

## Layout
- `flake.nix`: inputs and wiring only.
- `modules/darwin/default.nix` binds Home Manager to the primary user (set in `user.nix`) and imports both module directories.
- `modules/darwin/` holds system settings, macOS preferences and Homebrew. Keep each macOS feature or app in its own file, even for a single preference.
- `modules/programs/` holds native Home Manager modules. Use `programs`, `home` and `xdg` directly. Avoid custom feature toggles.
- `lib/listModules.nix` discovers direct Nix files and directories with a `default.nix`. Keep extra files beside that entry point. Register new module categories in `modules/darwin/default.nix`.
- `lib/mergeJson.nix` handles writable Home Manager JSON files. Keep shared agent instructions in `assets/global-instructions.md`.

## Packages
- List all GUI casks in `modules/darwin/homebrew.nix`.
- CLI tools go in `environment.systemPackages` (`nixpkgs`).
- Put a CLI tool in `homebrew.brews` only when it is missing or significantly outdated in `nixpkgs` (for example `mole`, `pinentry-mac`), and never list the same tool in both places.
- Remember `homebrew.onActivation.cleanup = "zap"` uninstalls unlisted Homebrew apps and their data on switch.

## Sorting and Style
- Keep lists sorted alphabetically: `homebrew.casks`, `homebrew.brews`, `homebrew.masApps`, `environment.systemPackages`, and `auto_install_extensions` in `modules/programs/zed/settings.json`.
- Group sibling Nix attributes instead of repeating prefixes (use `home = { ... };` and `programs = { ... };` to satisfy `statix`).
- Use `home.mergeJson` (not `home.file`) for JSON configs that apps also modify at runtime.
- Do not use em dashes in docs, READMEs, comments, or commit messages.

## Verification
Before committing or opening a PR, make sure CI checks pass:
- Format: `nix fmt -- --check .` (uses `alejandra`)
- Lint: `nix run nixpkgs#statix -- check .`
- Dead code: `nix run nixpkgs#deadnix -- --fail .`
- Eval: `nix eval .#darwinConfigurations.olek.system.drvPath`
