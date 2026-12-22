{pkgs, ...}: {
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
}
