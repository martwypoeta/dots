{
  user,
  importModules,
  ...
}: {
  imports = importModules ./modules/programs ++ importModules ./modules/darwin;

  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 5;
  home-manager.users.${user}.home.stateVersion = "25.11";

  olek = {
    darwin = {
      defaults.enable = true;
      dock.enable = true;
      finder.enable = true;
      packages.enable = true;
      safari.enable = true;
      touchid.enable = true;
    };

    programs = {
      chatgpt.enable = true;
      claude-code.enable = true;
      codex.enable = true;
      fish.enable = true;
      ghostty.enable = true;
      git.enable = true;
      gpg.enable = true;
      opencode.enable = true;
      starship.enable = true;
      zed.enable = true;
      zoxide.enable = true;
    };
  };
}
