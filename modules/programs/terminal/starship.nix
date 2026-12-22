{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.terminal.starship.enable = lib.mkEnableOption "Starship";

  config = lib.mkIf config.olek.programs.terminal.starship.enable {
    home-manager.users.${user}.programs.starship = {
      enable = true;
      enableFishIntegration = config.olek.programs.terminal.fish.enable;
      presets = ["no-nerd-font"];
    };
  };
}
