{lib, ...}: let
  profile = "Clear Dark";
  bundled = "/System/Applications/Utilities/Terminal.app/Contents/Resources/Initial Settings/${profile}.terminal";
in {
  targets.darwin.defaults."com.apple.Terminal" = {
    "Default Window Settings" = profile;
    "Startup Window Settings" = profile;
  };

  # ai slop script to set the Terminal window size because the default annoyed me
  home.activation.terminal = lib.hm.dag.entryAfter ["writeBoundary"] ''
    # Use the bundled profile until Terminal has saved its own copy
    current=$(defaults export com.apple.Terminal - 2>/dev/null |
      plutil -extract "Window Settings.${profile}" xml1 -o - - 2>/dev/null) || current=$(cat "${bundled}")

    resized=$(plutil -replace columnCount -integer 154 -o - - <<< "$current" |
      plutil -replace rowCount -integer 40 -o - -)

    run defaults write com.apple.Terminal "Window Settings" -dict-add "${profile}" "$resized"
  '';
}
