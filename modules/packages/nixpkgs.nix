# Plain nixpkgs packages. `pkg add` and `pkg remove` edit ../../packages.json;
# nothing else is generated.
{ self, ... }:
{
  perSystem =
    { pkgs, lib, ... }:
    let
      names = builtins.fromJSON (builtins.readFile (self + "/packages.json"));
    in
    {
      packages = lib.genAttrs names (
        name:
        lib.attrByPath (lib.splitString "." name) (throw "nixpkgs has no package '${name}'") pkgs
      );
    };
}
