# AGENTS.md

Conventions for editing this macOS `nix-darwin` + `home-manager` repository.

## Layout
- `flake.nix`: inputs and wiring only.
- `modules/darwin/`: system-level modules (`system.nix`, `defaults.nix`, `homebrew.nix`).
- `modules/home/`: one module per app. Apps with extra config files get a subdirectory with `default.nix` next to those files.

## Packages
- GUI apps go in `homebrew.casks`.
- CLI tools go in `environment.systemPackages` (`nixpkgs`).
- Put a CLI tool in `homebrew.brews` only when it is missing or significantly outdated in `nixpkgs` (for example `mole`, `pinentry-mac`), and never list the same tool in both places.
- Remember `homebrew.onActivation.cleanup = "zap"` uninstalls unlisted Homebrew apps and their data on switch.

## Sorting and Style
- Keep lists sorted alphabetically: `homebrew.casks`, `homebrew.brews`, `homebrew.masApps`, `environment.systemPackages`, `imports` in `modules/home/default.nix`, and `auto_install_extensions` in `modules/home/zed/settings.json`.
- Group sibling Nix attributes instead of repeating prefixes (use `home = { ... };` and `programs = { ... };` to satisfy `statix`).
- Use `home.mergeJson` (not `home.file`) for JSON configs that apps also modify at runtime.
- Do not use em dashes in docs, READMEs, comments, or commit messages.

## Verification
Before committing or opening a PR, make sure CI checks pass:
- Format: `nix fmt -- --check .` (uses `alejandra`)
- Lint: `nix run nixpkgs#statix -- check .`
- Dead code: `nix run nixpkgs#deadnix -- --fail .`
- Eval: `nix eval .#darwinConfigurations.olek.system.drvPath`
