{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.terminal.zoxide.enable = lib.mkEnableOption "zoxide";

  config = lib.mkIf config.olek.programs.terminal.zoxide.enable {
    home-manager.users.${user} = {
      programs.zoxide = {
        enable = true;
        enableFishIntegration = config.olek.programs.terminal.fish.enable;
      };
      home.shellAliases.cd = "z";
    };
  };
}
