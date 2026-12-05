# The desktop's look, copied from the workstation into ./assets:
#
#   assets/themes/Juno-ocean     GTK 2/3/4, Metacity and GNOME Shell theme
#   assets/icons/Colloid-Teal*   icon theme (Dark is used; its symlinks lead
#                                into the other two, so all three are kept)
#   assets/icons/Anya-Melfissa-v2, Firefly   cursor themes (Anya is used)
#   assets/backgrounds           wallpapers (~/.local/share/backgrounds)
#   assets/face.gif              user picture (~/.face, read by GDM/AccountsService)
#
# GNOME Shell and the host's GTK apps run outside pkg42's view, so homeless
# cannot mount these: `gnome-style` copies them into the real home
# (~/.themes, ~/.icons, ~/.local/share/backgrounds) and loads the dconf keys
# below. A theme directory there is replaced by the copy here; other themes
# are left alone. JetBrains Mono Nerd Font comes from nixpkgs into ~/.fonts,
# without replacing fonts that are already there.
{ inputs, lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      # Through `self` the assets are not copied into the store a second time.
      assets = "${inputs.self}/assets";
      wallpaper = "2026-07-24-15-56-15-video-capture-t0000.00seg-687.png";
      lockscreen = "2025-05-16-14-16-52-wallpaper.png";

      rsync = "${lib.getExe pkgs.rsync} -a --chmod=u+w";
      fonts = "${pkgs.nerd-fonts.jetbrains-mono}/share/fonts/truetype/NerdFonts/JetBrainsMono";
    in
    {
      # @HOME@ is the real home, filled in when gnome-style runs.
      homeless.dconf.settings = {
        "org/gnome/desktop/interface" = {
          gtk-theme = "Juno-ocean";
          icon-theme = "Colloid-Teal-Dark";
          cursor-theme = "Anya-Melfissa-v2";
          cursor-size = 32;
          font-antialiasing = "grayscale";
          font-hinting = "slight";
        };
        "org/gnome/desktop/wm/preferences".theme = "Juno-ocean";
        "org/gnome/desktop/background" = {
          color-shading-type = "solid";
          picture-options = "zoom";
          picture-uri = "file://@HOME@/.local/share/backgrounds/${wallpaper}";
          picture-uri-dark = "file://@HOME@/.local/share/backgrounds/${wallpaper}";
          primary-color = "#000000";
          secondary-color = "#000000";
        };
        "org/gnome/desktop/screensaver" = {
          picture-options = "zoom";
          picture-uri = "file://@HOME@/.local/share/backgrounds/${lockscreen}";
        };
      };

      homeless.programs.gnome-shell.extraCommands = ''
        mkdir -p "$HOME/.icons" "$HOME/.themes" "$HOME/.local/share/backgrounds" "$HOME/.fonts"
        for kind in icons themes; do
          for src in ${assets}/$kind/*; do
            name=$(basename "$src")
            if [ -d "$src" ]; then
              ${rsync} --delete "$src/" "$HOME/.$kind/$name/"
            else
              ${rsync} "$src" "$HOME/.$kind/$name"
            fi
          done
        done
        ${rsync} ${assets}/backgrounds/ "$HOME/.local/share/backgrounds/"
        ${rsync} ${assets}/face.gif "$HOME/.face"
        if [ -n "$(${rsync} --ignore-existing --out-format=%n ${fonts}/ "$HOME/.fonts/")" ]; then
          /usr/bin/fc-cache -f "$HOME/.fonts"
        fi
        echo "gnome-style: installed the themes, icons, cursors and wallpapers from assets/."
      '';
    };
}
