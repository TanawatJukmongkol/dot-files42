# The profile's frame: which systems, which nixpkgs, and the outputs pkg42
# reads besides `packages` (`loader` here, `homeless` in homeless/default.nix).
{ inputs, lib, ... }:
{
  systems = [ "x86_64-linux" ];

  perSystem =
    { system, ... }:
    {
      # pkg42 reads `loader.<system>`: declared per system, transposed to the top.
      options.loader = lib.mkOption {
        type = with lib.types; listOf package;
        default = [ ];
        description = ''
          Libraries for programs that were not built by Nix and need something
          the host lacks, such as a newer glibc. An empty list turns this off.
        '';
      };

      config._module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    };

  transposition.loader = { };
}
