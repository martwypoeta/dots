{
  config,
  lib,
  ...
}: {
  options.olek.darwin.safari.enable = lib.mkEnableOption "Safari preferences";

  config = lib.mkIf config.olek.darwin.safari.enable {
    system.defaults.CustomUserPreferences."com.apple.Safari" = {
      AlwaysRestoreSessionAtLaunch = true;
      ExcludePrivateWindowWhenRestoringSessionAtLaunch = true;
      ShowFullURLInSmartSearchField = true;
      AutoOpenSafeDownloads = false;
      # Safari ignores the NSGlobalDomain ones
      WebAutomaticSpellingCorrectionEnabled = false;
      WebAutomaticQuoteSubstitutionEnabled = false;
      WebAutomaticDashSubstitutionEnabled = false;
    };
  };
}
