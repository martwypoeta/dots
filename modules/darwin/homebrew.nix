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
    };

    casks = [
      "chatgpt"
      "claude"
      "discord"
      "figma"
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
  };
}
