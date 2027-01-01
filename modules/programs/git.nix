{lib, ...}: {
  programs.git = {
    enable = true;
    package = null;
    # off until the GPG secret key is restored on this Mac
    signing.signByDefault = false;

    settings = {
      user.name = "martwypoeta";
      user.email = "269540815+martwypoeta@users.noreply.github.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      checkout.defaultRemote = "origin";
    };
  };

  # without ~/.gitconfig, `git config --global` tries to write the read-only file from home-manager
  home.activation.ensureGitconfig = lib.hm.dag.entryAfter ["linkGeneration"] ''
    [[ -e "$HOME/.gitconfig" ]] || run touch "$HOME/.gitconfig"
  '';
}
