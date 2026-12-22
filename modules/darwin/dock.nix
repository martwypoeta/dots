{
  config,
  lib,
  ...
}: {
  options.olek.darwin.dock.enable = lib.mkEnableOption "custom Dock settings";

  config = lib.mkIf config.olek.darwin.dock.enable {
    system.defaults.dock = {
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
  };
}
