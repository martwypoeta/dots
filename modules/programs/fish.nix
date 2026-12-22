{lib, ...}: let
  flake = "~/Code/dots";
  rebuild = "sudo darwin-rebuild switch --flake ${flake}#olek";
in {
  programs.fish = {
    enable = true;
    interactiveShellInit = lib.mkBefore ''
      set -g fish_greeting
      # hide starship warnings like command timeouts, keep errors
      set -gx STARSHIP_LOG error
    '';
    shellAbbrs = {
      inherit rebuild;
      dots-update = "nix flake update --flake ${flake} && ${rebuild}";
      nix-gc = "sudo nix-collect-garbage -d";
    };
  };
}
