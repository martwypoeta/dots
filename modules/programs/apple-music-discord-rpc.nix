{
  config,
  inputs,
  pkgs,
  ...
}: let
  # The RPC stores its SQLite cache in the working directory
  start = pkgs.writeShellScript "apple-music-discord-rpc" ''
    set -eu
    cache="$HOME/Library/Application Support/apple-music-discord-rpc"
    /bin/mkdir -p "$cache"
    cd "$cache"
    exec ${pkgs.nodejs_24}/bin/node ${inputs.apple-music-discord-rpc}/music-rpc.ts
  '';
in {
  launchd.agents.apple-music-discord-rpc = {
    enable = true;
    config = {
      ProgramArguments = ["${start}"];
      KeepAlive = true;
      EnvironmentVariables.NODE_EXTRA_CA_CERTS = "/etc/ssl/cert.pem";
      StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/apple-music-discord-rpc.log";
    };
  };
}
