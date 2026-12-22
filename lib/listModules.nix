lib: directory: let
  entries = removeAttrs (builtins.readDir directory) ["default.nix"];
  module = name: type: let
    path = directory + "/${name}";
  in
    if type == "regular" && lib.hasSuffix ".nix" name
    then {"${lib.removeSuffix ".nix" name}" = path;}
    else if type == "directory" && builtins.pathExists (path + "/default.nix")
    then {"${name}" = path + "/default.nix";}
    else {};
in
  lib.concatMapAttrs module entries
