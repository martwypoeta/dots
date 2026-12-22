{
  config,
  lib,
  ...
}: {
  options.olek.darwin.appearance.enable = lib.mkEnableOption "macOS appearance and window preferences";

  config = lib.mkIf config.olek.darwin.appearance.enable {
    system.defaults = {
      NSGlobalDomain = {
        AppleInterfaceStyle = "Dark";
        AppleIconAppearanceTheme = "RegularDark";
        AppleWindowTabbingMode = "always";
      };
      CustomUserPreferences.NSGlobalDomain.AppleAccentColor = 4;
    };
  };
}
