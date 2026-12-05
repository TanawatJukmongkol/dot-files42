# homeless-mgr: Home Manager for pkg42, with overlays instead of symlinks.
#
# Any module adds to `perSystem.homeless`, with Home Manager's options:
#
#   perSystem.homeless.programs.neovim = { enable = true; config = ../../dots/nvim; };
#   perSystem.homeless.xdg.configFile."foo/config" = ../../dots/foo/config;
#   perSystem.homeless.files.".foorc".text = "...";
#   perSystem.homeless.root."/etc/foo.conf" = ../../dots/foo.conf;
#   perSystem.homeless.except = [ "my-terminal" ];   # adds to lib.launchers
#   perSystem.homeless.programs.gnome-shell.enable = true;   # `gnome-style`, see desktop/gnome.nix
#   perSystem.homeless.dconf.settings."org/gnome/foo".bar = true;
#
# What it installs joins `packages`; the rest becomes the `homeless.<system>`
# output that pkg42 mounts at `pkg sync`.
{ inputs, ... }:
{
  imports = [ inputs.homeless.flakeModules.default ];
}
