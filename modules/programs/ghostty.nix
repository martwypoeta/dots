{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.ghostty.enable = lib.mkEnableOption "Ghostty";

  config = lib.mkIf config.olek.programs.ghostty.enable {
    homebrew.casks = ["ghostty"];
    home-manager.users.${user}.programs.ghostty = {
      enable = true;
      package = null;
      enableFishIntegration = config.olek.programs.terminal.fish.enable;
      settings = {
        background-blur = "macos-glass-regular";
        background-opacity = 0.7;
        window-padding-balance = true;
        window-save-state = "always";
        window-position-x = 263;
        window-position-y = 124;
        auto-update = "off";
      };
    };
  };
}
