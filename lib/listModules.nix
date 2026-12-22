lib: directory: let
  path = name: directory + "/${name}";
  isModule = name: type:
    name
    != "default.nix"
    && (
      type
      == "regular"
      && lib.hasSuffix ".nix" name
      || type == "directory" && builtins.pathExists (path name + "/default.nix")
    );
in
  map path (builtins.attrNames (lib.filterAttrs isModule (builtins.readDir directory)))
