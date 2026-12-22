{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.codex.enable = lib.mkEnableOption "Codex instructions";

  config = lib.mkIf config.olek.programs.codex.enable {
    home-manager.users.${user}.home.file.".codex/AGENTS.md".source = ../../shared/global-instructions.md;
  };
}
