{
  config,
  lib,
  pkgs,
  user,
  ...
}: {
  options.olek.darwin.packages.enable = lib.mkEnableOption "command-line tools";

  config = lib.mkIf config.olek.darwin.packages.enable {
    home-manager.users.${user}.home.sessionVariables.GH_NO_UPDATE_NOTIFIER = "1";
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
  };
}
