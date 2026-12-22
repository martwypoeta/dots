{
  config,
  inputs,
  ...
}: {
  nix-homebrew = {
    enable = true;
    user = config.system.primaryUser;
    autoMigrate = true;
    mutableTaps = false;
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
    };
  };

  homebrew = {
    enable = true;
    enableFishIntegration = true;
    taps = builtins.attrNames config.nix-homebrew.taps;
    greedyCasks = true;
    onActivation = {
      # uninstalls anything not listed here, app data included
      cleanup = "zap";
      upgrade = true;
      # skip Mac App Store apps on switch (update via App Store instead)
      extraEnv.HOMEBREW_BUNDLE_MAS_SKIP =
        builtins.concatStringsSep " " (map toString (builtins.attrValues config.homebrew.masApps));
    };

    casks = [
      "chatgpt"
      "claude"
      "discord"
      "ghostty"
      "helium-browser"
      "lunar-client"
      "opencode-desktop"
      "roblox"
      "robloxstudio"
      "spotify"
      "zed"
    ];

    brews = [
      "mole"
      "pinentry-mac"
    ];

    masApps = {
      Termius = 1176074088;
      "uBlock Origin Lite" = 6745342698;
    };
  };
}
