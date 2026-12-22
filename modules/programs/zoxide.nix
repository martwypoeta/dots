{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.zoxide.enable = lib.mkEnableOption "zoxide";

  config = lib.mkIf config.olek.programs.zoxide.enable {
    home-manager.users.${user} = {
      programs.zoxide = {
        enable = true;
        enableFishIntegration = config.olek.programs.fish.enable;
      };
      home.shellAliases.cd = "z";
    };
  };
}
