{importModules, ...}: {
  imports = importModules ./modules/darwin;

  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 5;
  system.primaryUser = "olek";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.olek = {
      imports = [./lib/mergeJson.nix] ++ importModules ./modules/programs;
      home = {
        stateVersion = "25.11";
        sessionPath = ["$HOME/.local/bin"];
        sessionVariables.GH_NO_UPDATE_NOTIFIER = "1";
        file.".hushlogin".text = "";
      };
    };
  };
}
