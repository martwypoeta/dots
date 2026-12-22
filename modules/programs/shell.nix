{
  home = {
    sessionPath = ["$HOME/.local/bin"];
    # no "last login" message in new terminals
    file.".hushlogin".text = "";
  };
}
