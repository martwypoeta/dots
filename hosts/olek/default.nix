{user, ...}: {
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 5;
  home-manager.users.${user}.home.stateVersion = "25.11";

  olek = {
    darwin = {
      appearance.enable = true;
      dock.enable = true;
      finder.enable = true;
      fonts.enable = true;
      keyboard.enable = true;
      login-window.enable = true;
      menu-bar.enable = true;
      music.enable = true;
      packages.enable = true;
      safari.enable = true;
      screenshots.enable = true;
      touchid.enable = true;
      trackpad.enable = true;
      writing-tools.enable = true;
    };
    programs = {
      chatgpt.enable = true;
      claude-code.enable = true;
      codex.enable = true;
      ghostty.enable = true;
      git.enable = true;
      gpg.enable = true;
      opencode.enable = true;
      zed.enable = true;
      terminal = {
        fish.enable = true;
        starship.enable = true;
        zoxide.enable = true;
      };
    };
  };
}
