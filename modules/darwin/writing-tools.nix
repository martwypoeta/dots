{
  config,
  lib,
  ...
}: {
  options.olek.darwin.writing-tools.enable = lib.mkEnableOption "custom Writing Tools preferences";

  config = lib.mkIf config.olek.darwin.writing-tools.enable {
    system.defaults.CustomSystemPreferences = {
      # disable Siri / Writing Tools floating lightweight UI in macOS 27
      "/Library/Preferences/FeatureFlags/Domain/WritingTools" = {
        LightweightUI_macOS.Enabled = false;
      };
    };

    # defaults write fails if the FeatureFlags/Domain directory doesn't exist yet
    system.activationScripts.defaults.text = lib.mkBefore ''
      mkdir -p /Library/Preferences/FeatureFlags/Domain
    '';
  };
}
