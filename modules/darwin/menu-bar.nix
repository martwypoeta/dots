{
  config,
  lib,
  ...
}: {
  options.olek.darwin.menu-bar.enable = lib.mkEnableOption "menu bar clock settings";

  config = lib.mkIf config.olek.darwin.menu-bar.enable {
    system.defaults.menuExtraClock = {
      ShowAMPM = true;
      ShowDate = 1;
      ShowDayOfWeek = true;
    };
  };
}
