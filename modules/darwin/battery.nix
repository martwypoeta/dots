{config, ...}: {
  system.defaults = {
    controlcenter.BatteryShowPercentage = true;
    # Show Energy Mode: "When Active" (false) instead of "Always" (true), no native option exists
    CustomUserPreferences."~${config.system.primaryUser}/Library/Preferences/ByHost/com.apple.controlcenter".BatteryShowEnergyMode = false;
  };
}
