{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.starship.enable = lib.mkEnableOption "Starship";

  config = lib.mkIf config.olek.programs.starship.enable {
    home-manager.users.${user}.programs.starship = {
      enable = true;
      enableFishIntegration = config.olek.programs.fish.enable;
      presets = ["no-nerd-font"];
    };
  };
}
