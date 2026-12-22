{
  pkgs,
  config,
  ...
}: let
  user = config.system.primaryUser;
in {
  fonts.packages = [../../assets/fonts/InputMono-Regular.ttf];
  users.knownUsers = [user];
  users.users.${user} = {
    home = "/Users/${user}";
    uid = 501;
    shell = pkgs.fish;
  };

  nix = {
    gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };
    optimise.automatic = true;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  programs.fish.enable = true;
  environment.shells = [pkgs.fish];

  # GUI apps don't inherit the shell env
  launchd.user.envVariables.OPENCODE_DISABLE_AUTOUPDATE = "1";

  nixpkgs.config.allowUnfree = true;
}
