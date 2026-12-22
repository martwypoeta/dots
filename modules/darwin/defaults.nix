{lib, ...}: {
  system = {
    defaults = {
      NSGlobalDomain = {
        AppleInterfaceStyle = "Dark";
        AppleIconAppearanceTheme = "RegularDark";
        AppleWindowTabbingMode = "always";
        "com.apple.trackpad.forceClick" = true;
        NSAutomaticCapitalizationEnabled = false;
        NSAutomaticInlinePredictionEnabled = false;
        NSAutomaticDashSubstitutionEnabled = false;
        NSAutomaticPeriodSubstitutionEnabled = false;
        NSAutomaticQuoteSubstitutionEnabled = false;
        NSAutomaticSpellingCorrectionEnabled = false;
      };

      trackpad = {
        Clicking = true;
        TrackpadRightClick = true;
      };

      menuExtraClock = {
        ShowAMPM = true;
        ShowDate = 1;
        ShowDayOfWeek = true;
      };

      loginwindow.LoginwindowText = "hewwo? (˶ᵔ ᵕ ᵔ˶)";
      screencapture.target = "clipboard";
      CustomUserPreferences = {
        "com.anthropic.claudefordesktop".disableAutoUpdates = true;
        "com.openai.codex" = {
          SUEnableAutomaticChecks = false;
          SUAutomaticallyUpdate = false;
        };

        NSGlobalDomain.AppleAccentColor = 4;
        "com.apple.Music".userWantsPlaybackNotifications = false;
        "com.apple.screencapture" = {
          showsClicks = true;
          target-screenshot = "clipboard";
        };
      };

      CustomSystemPreferences."/Library/Preferences/FeatureFlags/Domain/WritingTools".LightweightUI_macOS.Enabled = false;
    };

    # defaults write requires the feature flag directory to exist.
    activationScripts.defaults.text = lib.mkBefore ''
      mkdir -p /Library/Preferences/FeatureFlags/Domain
    '';
  };
}
