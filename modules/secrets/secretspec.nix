# secretspec: declared in ../../secretspec.toml, resolved at run time from the
# provider, so no value is ever in the store.
#
# A package listed here is installed wrapped: each of its programs starts as
#   secretspec run --file <secretspec.toml> --profile <profile> -- <program>
# Do not also list it in packages.json.
#
#   perSystem = { pkgs, ... }: {
#     secrets.packages.gh = pkgs.gh;
#   };
{ self, lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      cfg = config.secrets;
      spec = builtins.path {
        name = "secretspec.toml";
        path = self + "/secretspec.toml";
      };
      wrap =
        name: pkg:
        pkgs.symlinkJoin {
          name = "${pkg.name}-secretspec";
          paths = [ pkg ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            for bin in $out/bin/*; do
              real=$(readlink -f "$bin")
              rm "$bin"
              makeWrapper ${lib.getExe cfg.package} "$bin" \
                --add-flags "run --file ${spec} --profile ${cfg.profile} -- $real"
            done
          '';
          meta = pkg.meta or { };
          passthru.unwrapped = pkg;
        };
    in
    {
      options.secrets = {
        package = lib.mkOption {
          type = lib.types.package;
          default = pkgs.secretspec;
          description = "The secretspec CLI used by wrapped packages and installed in the profile.";
        };
        profile = lib.mkOption {
          type = lib.types.str;
          default = "default";
          description = "secretspec profile wrapped packages resolve from.";
        };
        packages = lib.mkOption {
          type = with lib.types; attrsOf package;
          default = { };
          description = "Packages to install wrapped with `secretspec run`, by attribute name.";
        };
      };

      config.packages = {
        secretspec = cfg.package;
      }
      // lib.mapAttrs wrap cfg.packages;
    };
}
