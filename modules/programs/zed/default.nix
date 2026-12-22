{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.zed.enable = lib.mkEnableOption "Zed";

  config = lib.mkIf config.olek.programs.zed.enable {
    homebrew.casks = ["zed"];
    home-manager.users.${user} = {
      home.mergeJson.".config/zed/settings.json" = ./settings.json;
    };
  };
}
