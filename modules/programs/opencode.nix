{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.opencode.enable = lib.mkEnableOption "OpenCode";

  config = lib.mkIf config.olek.programs.opencode.enable {
    homebrew.casks = ["opencode-desktop"];
    launchd.user.envVariables.OPENCODE_DISABLE_AUTOUPDATE = "1";
    home-manager.users.${user}.xdg.configFile."opencode/AGENTS.md".source = ../../assets/global-instructions.md;
  };
}
