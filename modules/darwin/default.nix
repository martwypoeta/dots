{
  config,
  inputs,
  lib,
  ...
}: let
  listModules = import ../../lib/listModules.nix lib;
in {
  imports = listModules ./.;

  system.stateVersion = 5;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    backupFileExtension = "backup";
    users.${config.system.primaryUser} = {
      imports = [../../lib/mergeJson.nix] ++ listModules ../programs;
      home.stateVersion = "25.11";
    };
  };
}
