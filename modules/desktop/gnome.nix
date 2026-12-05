# GNOME Shell (the host's, 42.9) and its extensions, as declared state, through
# homeless' programs.gnome-shell (homeless-mgr modules/programs/gnome-shell.nix).
#
# GNOME Shell runs outside pkg42's view and keeps its settings in dconf, so
# homeless cannot mount them. Instead `gnome-style` loads them into dconf:
#
#   dots/gnome/shell.dconf   /org/gnome/shell/: enabled and disabled
#                            extensions, favourites, keybindings and every
#                            extension's settings (`dconf dump /org/gnome/shell/`)
#   below                    accents from the Stylix scheme (modules/style/stylix.nix)
#
# Run `gnome-style` after `pkg sync`. It overwrites the keys in these files,
# so a change made in an extension's preferences is lost unless it is copied
# here first: `dconf dump /org/gnome/shell/ > dots/gnome/shell.dconf`.
#
# The extensions stay installed in ~/.local/share/gnome-shell/extensions:
# nixpkgs' gnomeExtensions are built for newer GNOME and do not run on 42.
# `gnome-style` installs any enabled extension that is missing from
# extensions.gnome.org, choosing the build for GNOME 42, and restarts GNOME
# Shell when an extension changed (X11; on Wayland it says to log out).
#
# Other modules add to it: themes, icons, cursors and wallpapers
# (desktop/look.nix), Pano's libraries (desktop/pano.nix), Pop Shell
# (desktop/pop-shell.nix).
{ lib, ... }:
{
  perSystem =
    { config, ... }:
    let
      c = config.stylix.withHashtag;
      rgb = config.stylix.rgb;
      rgba = name: "rgb(${toString rgb.${name}.r},${toString rgb.${name}.g},${toString rgb.${name}.b})";
    in
    {
      homeless.programs.gnome-shell.enable = true;
      homeless.dconf.files."/org/gnome/shell/" = ../../dots/gnome/shell.dconf;

      homeless.dconf.settings = {
        "org/gnome/desktop/interface".color-scheme =
          if config.stylix.polarity == "dark" then "prefer-dark" else "default";

        "org/gnome/shell/extensions/pop-shell".hint-color-rgba = rgba "base0D";

        "org/gnome/shell/extensions/dash-to-panel" =
          {
            dot-color-override = true;
            focus-highlight-color = c.base05;
          }
          // lib.listToAttrs (
            lib.concatMap (i: [
              (lib.nameValuePair "dot-color-${toString i}" c.base0D)
              (lib.nameValuePair "dot-color-unfocused-${toString i}" c.base04)
            ]) [ 1 2 3 4 ]
          );
      };
    };
}
