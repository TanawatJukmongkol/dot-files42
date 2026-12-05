# Libraries the Pano clipboard extension (pano@elhan.io) needs on GNOME 42:
# GSound and libgda 5 (SQLite), through GObject introspection. The host has
# libgsound0 but neither typelib, nor libgda, and there is no root to apt
# install them. Without them Pano fails with
#   Requiring GSound, version none: Typelib file for namespace 'GSound' ...
#
# GNOME Shell is a host program and cannot load from /nix, so these are
# Ubuntu 22.04's own packages (the host's), unpacked here and copied by
# `gnome-style` into ~/.local/lib/pkg42-gnome. A file in environment.d points
# the session at them:
#
#   GI_TYPELIB_PATH     the Gda-5.0 and GSound-1.0 typelibs
#   LD_LIBRARY_PATH     libgda-5.0.so.4 alone (the typelib names it bare)
#   GDA_TOP_BUILD_DIR   where libgda looks for its SQLite provider
#
# The session reads environment.d when it starts: log out and in once.
{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      ubuntu = path: hash: pkgs.fetchurl {
        url = "http://archive.ubuntu.com/ubuntu/pool/${path}";
        sha256 = hash;
      };
      debs = [
        (ubuntu "universe/libg/libgda5/libgda-5.0-4_5.2.10-2_amd64.deb"
          "81cc98a9f3f2734dc0274c72c621b312b269b7014e747139ec627dbf524b77ff")
        (ubuntu "universe/libg/libgda5/gir1.2-gda-5.0_5.2.10-2_amd64.deb"
          "d47fa5912c9a6fa9423b4ee803ef0cc838dc7820652408b10ac8092f407257a9")
        (ubuntu "main/g/gsound/gir1.2-gsound-1.0_1.0.3-2build1_amd64.deb"
          "e26a9e673b8b1c7ba3cad8bb0d4501a896f253caf03ee268138e4420b5d50b08")
      ];

      # Unpacked as they are: no patchelf, they run against the host's libraries.
      libs = pkgs.runCommand "pano-gnome42-libs" { nativeBuildInputs = [ pkgs.dpkg ]; } ''
        for deb in ${lib.concatStringsSep " " debs}; do dpkg-deb -x "$deb" x; done
        lib=x/usr/lib/x86_64-linux-gnu
        mkdir -p $out/lib $out/girepository-1.0
        cp -a $lib/libgda-5.0.so.4 $lib/libgda-5.0.so.4.* $lib/libgda-5.0 $out/lib/
        cp -a $lib/girepository-1.0/Gda-5.0.typelib $lib/girepository-1.0/GSound-1.0.typelib $out/girepository-1.0/
      '';
    in
    {
      homeless.programs.gnome-shell.extraCommands = ''
        pano="$HOME/.local/lib/pkg42-gnome"
        ${lib.getExe pkgs.rsync} -a --delete --chmod=u+w ${libs}/ "$pano/"
        mkdir -p "$HOME/.config/environment.d"
        cat > "$HOME/.config/environment.d/60-pkg42-gnome.conf" <<EOF
        # Written by gnome-style (pkg42 modules/desktop/pano.nix): Pano's libraries.
        GI_TYPELIB_PATH=$pano/girepository-1.0
        LD_LIBRARY_PATH=$pano/lib
        GDA_TOP_BUILD_DIR=$pano/lib/libgda-5.0
        EOF
        if [ "$(/usr/bin/systemctl --user show-environment | grep '^GI_TYPELIB_PATH=' || true)" != "GI_TYPELIB_PATH=$pano/girepository-1.0" ]; then
          echo "gnome-style: Pano's libraries are installed; log out and in for GNOME Shell to load them."
        fi
      '';
    };
}
