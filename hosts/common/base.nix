{
  importModules,
  user,
  ...
}: {
  imports =
    importModules ../../modules/programs
    ++ importModules ../../modules/programs/terminal;

  nixpkgs.config.allowUnfree = true;
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.${user} = {
      imports = importModules ../../modules/home;
      home = {
        sessionPath = ["$HOME/.local/bin"];
        # no "last login" line in new terminals
        file.".hushlogin".text = "";
      };
    };
  };
}
