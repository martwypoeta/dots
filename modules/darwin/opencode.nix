{
  # disable self-updates through launchd, GUI apps don't inherit the shell env
  launchd.user.envVariables.OPENCODE_DISABLE_AUTOUPDATE = "1";
}
