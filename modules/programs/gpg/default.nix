{
  config,
  lib,
  user,
  ...
}: {
  options.olek.programs.gpg.enable = lib.mkEnableOption "GPG";

  config = lib.mkIf config.olek.programs.gpg.enable {
    home-manager.users.${user} = {
      programs.gpg = {
        enable = true;
        publicKeys = [
          {
            source = ./public-key.txt;
            trust = "ultimate";
          }
        ];
      };

      home.file.".gnupg/gpg-agent.conf" = {
        source = ./gpg-agent.conf;
        force = true;
      };
    };
  };
}
