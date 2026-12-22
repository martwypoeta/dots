{
  description = "My personal macOS config, built with nix-darwin and home-manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew = {
      url = "github:zhaofengli/nix-homebrew";
    };
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
  };

  outputs = inputs @ {
    nixpkgs,
    nix-darwin,
    ...
  }: let
    inherit (nixpkgs) lib;
    listModules = import ./lib/listModules.nix lib;
  in {
    darwinConfigurations.olek = nix-darwin.lib.darwinSystem {
      specialArgs = {
        inherit inputs;
        user = "olek";
        importModules = directory: lib.attrValues (listModules directory);
      };
      modules = [
        ./hosts/common/base.nix
        ./hosts/common/darwin.nix
        ./hosts/olek
        inputs.home-manager.darwinModules.home-manager
        inputs.nix-homebrew.darwinModules.nix-homebrew
      ];
    };

    formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.alejandra;
  };
}
