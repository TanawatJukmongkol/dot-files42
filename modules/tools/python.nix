# Replaces what used to be `pip install --user ...`: standalone CLI tools,
# plus a python3 with the libraries that were pulled in ad hoc (numpy, scipy,
# pillow, ...). Its flake8/pyflakes/pycodestyle/tifffile/websockets/etc.
# entry points land on PATH alongside python3 itself.
{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      naot = pkgs.nautilus-open-any-terminal;
      rsync = "${lib.getExe pkgs.rsync} -a --chmod=u+w";
    in
    {
      homeless.packages = {
        yt-dlp = pkgs.yt-dlp;
        meson = pkgs.meson;
        norminette = pkgs.norminette;
        nautilus-open-any-terminal = naot;
        python3-tools = pkgs.python3.withPackages (
          ps: with ps; [
            aggdraw
            attrs
            docopt
            flake8
            imageio
            lazy-loader
            mccabe
            networkx
            numpy
            pillow
            pycodestyle
            pyflakes
            scikit-image
            scipy
            tifffile
            typing-extensions
            websockets
          ]
        );
      };

      # Nautilus (a GTK app) runs outside pkg42's view and loads its
      # extensions from the real home, so homeless can't mount this one;
      # gnome-style copies it in instead (see desktop/look.nix).
      homeless.programs.gnome-shell.extraCommands = ''
        mkdir -p "$HOME/.local/share/nautilus-python/extensions"
        ${rsync} ${naot}/share/nautilus-python/extensions/nautilus_open_any_terminal.py \
          "$HOME/.local/share/nautilus-python/extensions/"
      '';
    };
}
