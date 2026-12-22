{config, ...}: {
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
}
