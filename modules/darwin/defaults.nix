{
  config,
  lib,
  ...
}: {
  system.defaults = {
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
      # save to disk by default instead of iCloud
      NSDocumentSaveNewDocumentsToCloud = false;
    };

    dock = {
      magnification = false;
      show-recents = false;
      persistent-apps = [
        "/System/Cryptexes/App/System/Applications/Safari.app"
        "/Applications/Discord.app"
        "/Applications/Ghostty.app"
        "/System/Applications/Mail.app"
        "/System/Applications/Notes.app"
        "/Applications/Spotify.app"
        "/Applications/ChatGPT.app"
        "/Applications/Zed.app"
        "/Applications/Zen.app"
        "/Applications/OpenCode.app"
      ];
      persistent-others = [];
      # hot corners: top left opens Launchpad (11), the rest are off (1)
      wvous-tl-corner = 11;
      wvous-tr-corner = 1;
      wvous-bl-corner = 1;
      wvous-br-corner = 1;
    };

    finder = {
      AppleShowAllFiles = true;
      # search the current folder, not the whole mac
      FXDefaultSearchScope = "SCcf";
      FXRemoveOldTrashItems = true;
      # icon view
      FXPreferredViewStyle = "icnv";
      ShowPathbar = true;
      NewWindowTarget = "Other";
      NewWindowTargetPath = "file://${config.users.users.${config.system.primaryUser}.home}/Downloads/";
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
    screencapture.target = "clipboard";
    # custom lock screen message
    loginwindow.LoginwindowText = "hewwo? (˶ᵔ ᵕ ᵔ˶)";

    # keys with no first-class option
    CustomSystemPreferences = {
      # disable Siri / Writing Tools floating lightweight UI in macOS 27
      "/Library/Preferences/FeatureFlags/Domain/WritingTools" = {
        LightweightUI_macOS.Enabled = false;
      };
    };

    CustomUserPreferences = {
      NSGlobalDomain = {
        AppleAccentColor = 4;
      };

      # Homebrew handles upgrades for these desktop apps.
      "com.anthropic.claudefordesktop".disableAutoUpdates = true;
      "com.openai.codex" = {
        SUEnableAutomaticChecks = false;
        SUAutomaticallyUpdate = false;
      };

      "com.apple.finder".ShowRecentTags = false;
      "com.apple.Music".userWantsPlaybackNotifications = false;

      "com.apple.screencapture" = {
        showsClicks = true;
        target-screenshot = "clipboard";
      };

      "com.apple.Safari" = {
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
  };

  # defaults write fails if the FeatureFlags/Domain directory doesn't exist yet
  system.activationScripts.defaults.text = lib.mkBefore ''
    mkdir -p /Library/Preferences/FeatureFlags/Domain
  '';
}
