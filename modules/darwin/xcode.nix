{lib, ...}: {
  # Homebrew checks the Xcode license even during cleanup
  system.activationScripts.homebrew.text = lib.mkBefore ''
    xcode=/Applications/Xcode.app/Contents/Developer
    if [ -d "$xcode" ]; then
      if [ "$(xcode-select -p)" != "$xcode" ]; then
        xcode-select -s "$xcode"
      fi
      if ! xcodebuild -license check >/dev/null 2>&1; then
        echo >&2 "accepting the Xcode license..."
        xcodebuild -license accept
      fi
    fi
  '';
}
