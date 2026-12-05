# direnv, behind `direnv.enable`. When enabled it is installed and its hook is
# appended to ~/.zshrc (modules/shell/zsh.nix); `use flake` gets
# `nix print-dev-env` from pkg42's nix. Already in homeless.lib.launchers, so
# it keeps the real home.
{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    {
      options.direnv = {
        enable = lib.mkEnableOption "direnv and its zsh hook";
        package = lib.mkPackageOption pkgs "direnv" { };
      };

      config = lib.mkMerge [
        { direnv.enable = true; }
        (lib.mkIf config.direnv.enable {
          homeless.packages.direnv = config.direnv.package;
        })
      ];
    };
}
