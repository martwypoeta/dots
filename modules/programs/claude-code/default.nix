{
  inputs,
  pkgs,
  ...
}: {
  programs.claude-code = {
    enable = true;
    package = inputs.claude-code-nix.packages.${pkgs.stdenv.hostPlatform.system}.default;
    context = ../../../assets/global-instructions.md;
  };

  home.mergeJson.".claude.json" = ./config.json;
  home.mergeJson.".claude/settings.json" = ./settings.json;
}
