{
  config,
  lib,
  ...
}: {
  options.olek.darwin.music.enable = lib.mkEnableOption "Music notification preferences";

  config = lib.mkIf config.olek.darwin.music.enable {
    system.defaults.CustomUserPreferences."com.apple.Music".userWantsPlaybackNotifications = false;
  };
}
