{lib, ...}: {
  programs.git = {
    enable = true;
    # macOS ships git
    package = null;
    signing.signByDefault = true;

    settings = {
      user.name = "martwypoeta";
      user.email = "269540815+martwypoeta@users.noreply.github.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      checkout.defaultRemote = "origin";
    };
  };

  # `git config --global` writes to ~/.gitconfig when it exists, otherwise to the
  # read-only ~/.config/git/config managed by home-manager. gh needs a writable
  # target for the credential helper it installs on `gh auth login`.
  home.activation.ensureGitconfig = lib.hm.dag.entryAfter ["linkGeneration"] ''
    if [[ ! -e "$HOME/.gitconfig" ]]; then
      $DRY_RUN_CMD touch "$HOME/.gitconfig"
    fi
  '';

  # gh is updated by nix
  home.sessionVariables.GH_NO_UPDATE_NOTIFIER = "1";
}
