# Pop Shell (pop-shell@system76.com), System76's tiling extension, built from
# its source: it is not on extensions.gnome.org, and nixpkgs' gnomeExtensions
# build is for newer GNOME. The `master_jammy` branch is the one for Ubuntu
# 22.04's GNOME 42.
#
# Given to homeless' programs.gnome-shell.extensions: `gnome-style` copies the
# build into ~/.local/share/gnome-shell/extensions, enables it and, when that
# changed anything, restarts GNOME Shell (desktop/gnome.nix).
# Its settings are in dots/gnome/shell.dconf, under [extensions/pop-shell].
# Upstream's `make configure` (which rewrites GNOME's own keybindings) is not
# run: those keybindings are declared state in shell.dconf too.
#
# To update: put the newest master_jammy commit in `rev`, set `hash` to
# lib.fakeHash, and `pkg build .#gnome-style` prints the right one.
{
  perSystem =
    { pkgs, ... }:
    let
      pop-shell = pkgs.stdenvNoCC.mkDerivation {
        pname = "gnome-shell-extension-pop-shell";
        version = "1.2.0-unstable-2026-04-07";

        src = pkgs.fetchFromGitHub {
          owner = "pop-os";
          repo = "shell";
          rev = "67ef96c36bba6ab7185ecf7ee4984b95f34c2b8a";
          hash = "sha256-dpbxaOVegKmQEeM4mrNRPQ8OSTWKCZmcTxUXRpC/VGo=";
        };

        # tsc, and glib-compile-schemas for its settings schema.
        nativeBuildInputs = [ pkgs.typescript pkgs.glib ];

        postPatch = "patchShebangs scripts";
        buildPhase = ''
          runHook preBuild
          make compile
          runHook postBuild
        '';
        installPhase = ''
          runHook preInstall
          cp -r _build $out
          runHook postInstall
        '';
      };
    in
    {
      homeless.programs.gnome-shell.extensions = [
        { id = "pop-shell@system76.com"; package = pop-shell; }
      ];
    };
}
