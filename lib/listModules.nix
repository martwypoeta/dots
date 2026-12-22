lib: directory: let
  entries = removeAttrs (builtins.readDir directory) ["default.nix"];
  module = name: type: let
    path = directory + "/${name}";
  in
    if type == "regular" && lib.hasSuffix ".nix" name
    then [path]
    else if type == "directory" && builtins.pathExists (path + "/default.nix")
    then [(path + "/default.nix")]
    else [];
in
  lib.concatLists (lib.mapAttrsToList module entries)
