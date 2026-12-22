{
  config,
  lib,
  ...
}: {
  options.olek.programs.chatgpt.enable = lib.mkEnableOption "ChatGPT";

  config = lib.mkIf config.olek.programs.chatgpt.enable {
    homebrew.casks = ["chatgpt"];
    system.defaults.CustomUserPreferences."com.openai.codex" = {
      SUEnableAutomaticChecks = false;
      SUAutomaticallyUpdate = false;
    };
  };
}
