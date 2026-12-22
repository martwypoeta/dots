{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.claude-code.enable = lib.mkEnableOption "Claude Desktop and Claude Code";

  config = lib.mkIf config.olek.programs.claude-code.enable {
    homebrew.casks = ["claude"];
    system.defaults.CustomUserPreferences."com.anthropic.claudefordesktop".disableAutoUpdates = true;
    home-manager.users.${user} = {
      programs.claude-code = {
        enable = true;
        context = ../../../shared/global-instructions.md;
      };

      home.mergeJson.".claude.json" = ./config.json;
      home.mergeJson.".claude/settings.json" = ./settings.json;
    };
  };
}
