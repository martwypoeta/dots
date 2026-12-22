{
  programs.claude-code = {
    enable = true;
    context = ../../../assets/global-instructions.md;
  };

  home.mergeJson.".claude.json" = ./config.json;
  home.mergeJson.".claude/settings.json" = ./settings.json;
}
