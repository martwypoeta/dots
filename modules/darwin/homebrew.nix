{
  config,
  inputs,
  ...
}: {
  nix-homebrew = {
    enable = true;
    # brew from our own brew-src input, the version is the tag it's pinned to in flake.lock
    package = let
      lock = builtins.fromJSON (builtins.readFile ../../flake.lock);
      version = lock.nodes.${lock.nodes.root.inputs.brew-src}.original.ref;
    in
      inputs.brew-src
      // {
        name = "brew-${version}";
        inherit version;
      };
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
      "claude"
      "ghostty"
      "roblox"
      "spotify"
      "t3-code"
      "discord"
      "zed"
      "zen"
      "chatgpt"
      "antigravity"
    ];

    brews = [
      "gh"
      "mole"
      "pinentry-mac"
    ];

    masApps = {
      Termius = 1176074088;
      Xcode = 497799835;
      "uBlock Origin Lite" = 6745342698;
    };
  };

  # runs after homebrew, so a fresh Xcode from the App Store is picked up in the same switch
  system.activationScripts.postActivation.text = ''
    xcode=/Applications/Xcode.app/Contents/Developer
    if [ -d "$xcode" ] && [ "$(xcode-select -p)" != "$xcode" ]; then
      echo >&2 "selecting Xcode..."
      xcode-select -s "$xcode"
    fi
  '';
}
