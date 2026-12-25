{
  system.activationScripts.postActivation.text = ''
    xcode=/Applications/Xcode.app/Contents/Developer
    if [ -d "$xcode" ] && [ "$(xcode-select -p)" != "$xcode" ]; then
      echo >&2 "selecting Xcode..."
      xcode-select -s "$xcode"
    fi
  '';
}
