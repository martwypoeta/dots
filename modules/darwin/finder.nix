{
  config,
  lib,
  ...
}: {
  options.olek.darwin.finder.enable = lib.mkEnableOption "Finder preferences";

  config = lib.mkIf config.olek.darwin.finder.enable {
    system.defaults = {
      finder = {
        AppleShowAllFiles = true;
        # search the current folder, not the whole mac
        FXDefaultSearchScope = "SCcf";
        FXRemoveOldTrashItems = true;
        # icon view
        FXPreferredViewStyle = "icnv";
        ShowPathbar = true;
        NewWindowTarget = "Other";
        NewWindowTargetPath = "file://${config.users.users.${config.system.primaryUser}.home}/Downloads/";
      };

      CustomUserPreferences."com.apple.finder".ShowRecentTags = false;
    };
  };
}
