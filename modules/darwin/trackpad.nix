{
  config,
  lib,
  ...
}: {
  options.olek.darwin.trackpad.enable = lib.mkEnableOption "trackpad gestures and Force Click";

  config = lib.mkIf config.olek.darwin.trackpad.enable {
    system.defaults = {
      trackpad = {
        Clicking = true;
        TrackpadRightClick = true;
      };

      NSGlobalDomain."com.apple.trackpad.forceClick" = true;
    };
  };
}
