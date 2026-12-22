{
  importModules,
  pkgs,
  user,
  ...
}: {
  imports = importModules ../../modules/darwin;
  system.primaryUser = user;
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

  # GUI apps don't inherit the shell env, and the nixpkgs claude-code
  # wrapper only trusts the API's CA chain when NIX_SSL_CERT_FILE is set
  launchd.user.envVariables.NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
}
