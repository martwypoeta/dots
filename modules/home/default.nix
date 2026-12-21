{
  imports = [
    ./claude-code
    ./codex.nix
    ./ghostty.nix
    ./git.nix
    ./gpg
    ./merge-json.nix
    ./opencode.nix
    ./shell.nix
    ./zed
  ];

  home = {
    stateVersion = "25.11";
    sessionPath = ["$HOME/.local/bin"];
    # no "last login" line in new terminals
    file.".hushlogin".text = "";
  };
}
