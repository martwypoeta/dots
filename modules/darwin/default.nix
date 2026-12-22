{
  inputs,
  lib,
  ...
}: let
  listModules = import ../../lib/listModules.nix lib;
in {
  imports = listModules ./.;

  system.stateVersion = 5;
  system.primaryUser = "olek";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    backupFileExtension = "backup";
    users.olek = {
      imports = [../../lib/mergeJson.nix] ++ listModules ../programs;
      home = {
        stateVersion = "25.11";
        sessionPath = ["$HOME/.local/bin"];
        sessionVariables.GH_NO_UPDATE_NOTIFIER = "1";
        file.".hushlogin".text = "";
      };
    };
  };
}
