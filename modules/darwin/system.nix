{
  config,
  pkgs,
  ...
}: let
  user = config.system.primaryUser;
in {
  system.stateVersion = 5;
  system.primaryUser = "olek";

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

  # allow Touch ID and Apple Watch for sudo
  security.pam.services.sudo_local = {
    touchIdAuth = true;
    watchIdAuth = true;
  };

  launchd.user.envVariables = {
    # GUI apps don't inherit the shell env, and the nixpkgs claude-code
    # wrapper only trusts the API's CA chain when NIX_SSL_CERT_FILE is set
    NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
    # OpenCode Desktop is upgraded by Homebrew.
    OPENCODE_DISABLE_AUTOUPDATE = "1";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.${user} = import ../home;
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = [
    pkgs.alejandra
    pkgs.fastfetch
    pkgs.gh
    pkgs.jq
    # Nix language server (completions, diagnostics) for Zed's nix extension
    pkgs.nil
    pkgs.nodejs_24
    pkgs.pnpm
    pkgs.uv
  ];

  fonts.packages = [./fonts/InputMono-Regular.ttf];
}
