{
  config,
  lib,
  ...
}: {
  options.olek.darwin.touchid.enable = lib.mkEnableOption "Touch ID and Apple Watch for sudo";

  config = lib.mkIf config.olek.darwin.touchid.enable {
    # allow Touch ID and Apple Watch for sudo
    security.pam.services.sudo_local = {
      touchIdAuth = true;
      watchIdAuth = true;
    };
  };
}
