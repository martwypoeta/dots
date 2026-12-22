{
  config,
  lib,
  ...
}: {
  options.olek.darwin.login-window.enable = lib.mkEnableOption "the lock screen message";

  config = lib.mkIf config.olek.darwin.login-window.enable {
    # custom lock screen message
    system.defaults.loginwindow.LoginwindowText = "hewwo? (˶ᵔ ᵕ ᵔ˶)";
  };
}
