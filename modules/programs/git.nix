{lib, ...}: {
  programs.git = {
    enable = true;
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

  # small fix for .gitconfig permissions
  home.activation.ensureGitconfig = lib.hm.dag.entryAfter ["linkGeneration"] ''
    if [[ ! -e "$HOME/.gitconfig" ]]; then
      $DRY_RUN_CMD touch "$HOME/.gitconfig"
    fi
  '';
}
