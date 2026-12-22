{
  config,
  lib,
  ...
}: {
  options.olek.darwin.screenshots.enable = lib.mkEnableOption "screenshot preferences";

  config = lib.mkIf config.olek.darwin.screenshots.enable {
    system.defaults = {
      screencapture.target = "clipboard";
      CustomUserPreferences."com.apple.screencapture" = {
        showsClicks = true;
        target-screenshot = "clipboard";
      };
    };
  };
}
