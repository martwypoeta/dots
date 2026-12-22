{
  config,
  lib,
  ...
}: {
  options.olek.darwin.keyboard.enable = lib.mkEnableOption "custom typing preferences";

  config = lib.mkIf config.olek.darwin.keyboard.enable {
    system.defaults.NSGlobalDomain = {
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticInlinePredictionEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
    };
  };
}
