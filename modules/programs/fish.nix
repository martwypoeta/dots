{lib, ...}: {
  programs.fish = {
    enable = true;
    interactiveShellInit = lib.mkBefore ''
      set -g fish_greeting
      # hide starship warnings like command timeouts, keep errors
      set -gx STARSHIP_LOG error
    '';
    shellAbbrs = {
      rebuild = "sudo darwin-rebuild switch --flake ~/Code/dots#olek";
      dots-update = "nix flake update --flake ~/Code/dots && sudo darwin-rebuild switch --flake ~/Code/dots#olek";
      nix-gc = "sudo nix-collect-garbage -d";
    };
  };
}
