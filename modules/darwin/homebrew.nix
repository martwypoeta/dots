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
      cleanup = "zap";
      upgrade = true;
      # Leave updates to the App Store
      extraEnv.HOMEBREW_BUNDLE_MAS_SKIP = toString (builtins.attrValues config.homebrew.masApps);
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
      "tinycast"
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
