# AGENTS.md

Conventions for editing this macOS `nix-darwin` + `home-manager` repository.

## Layout
- `flake.nix`: inputs and wiring only.
- `hosts/olek/default.nix` selects features. Keep shared settings in `hosts/common/`.
- `modules/darwin/` holds macOS features under `olek.darwin` and the Homebrew infrastructure.
- `modules/programs/` holds app modules under `olek.programs`. Shell tools go in `terminal/` under `olek.programs.terminal`.
- Declare feature switches with `lib.mkEnableOption` and guard the entire feature with `lib.mkIf`. Keep installation and configuration together.
- `lib/listModules.nix` discovers direct Nix files and directories with a `default.nix`. Keep extra files beside that entry point. Register new module categories in a common profile.
- `modules/home/` holds Home Manager helpers. Keep shared agent instructions in `shared/global-instructions.md`.

## Packages
- List install-only GUI apps in `modules/darwin/homebrew.nix`. Declare casks for configured apps in their program modules.
- CLI tools go in `environment.systemPackages` (`nixpkgs`).
- Put a CLI tool in `homebrew.brews` only when it is missing or significantly outdated in `nixpkgs` (for example `mole`, `pinentry-mac`), and never list the same tool in both places.
- Remember `homebrew.onActivation.cleanup = "zap"` uninstalls unlisted Homebrew apps and their data on switch.

## Sorting and Style
- Keep lists sorted alphabetically: `homebrew.casks`, `homebrew.brews`, `homebrew.masApps`, `environment.systemPackages`, feature names within each host group, and `auto_install_extensions` in `modules/programs/zed/settings.json`.
- Group sibling Nix attributes instead of repeating prefixes (use `home = { ... };` and `programs = { ... };` to satisfy `statix`).
- Use `home.mergeJson` (not `home.file`) for JSON configs that apps also modify at runtime.
- Do not use em dashes in docs, READMEs, comments, or commit messages.

## Verification
Before committing or opening a PR, make sure CI checks pass:
- Format: `nix fmt -- --check .` (uses `alejandra`)
- Lint: `nix run nixpkgs#statix -- check .`
- Dead code: `nix run nixpkgs#deadnix -- --fail .`
- Eval: `nix eval .#darwinConfigurations.olek.system.drvPath`
