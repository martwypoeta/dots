{
  config,
  pkgs,
  ...
}: let
  user = config.system.primaryUser;
in {
  system.primaryUser = "olek";

  users = {
    knownUsers = [user];
    users.${user} = {
      home = "/Users/${user}";
      uid = 501;
      shell = pkgs.fish;
    };
  };

  programs.fish.enable = true;
  environment.shells = [pkgs.fish];
}
