# Stylix-style theming: one base16 scheme for every program.
#
# Stylix itself is a Home Manager module and homeless is not Home Manager, so
# this does its job by hand: it reads a base16 scheme from the
# tinted-theming/schemes pin (`tack update base16-schemes`) and other modules
# read `config.stylix.colors` to write their themes:
#
#   ghostty   modules/terminal/ghostty.nix   palette appended to its config
#   btop      modules/tools/btop.nix         ~/.config/btop/themes/stylix.theme
#   neovim    modules/editor/nvim.nix        mini.base16 with this palette
#   zsh       agnoster draws with the terminal's 16 colours: ghostty's palette
#   GNOME     modules/desktop/gnome.nix      dconf accents, applied by `gnome-style`
#
# Change the scheme here and `pkg sync` (GNOME: then run `gnome-style`).
{ inputs, lib, ... }:
{
  perSystem =
    { config, ... }:
    let
      cfg = config.stylix;

      # A scheme's palette lines, `  base0D: "#73d0ff"`, without a YAML parser
      # (and without import-from-derivation).
      parse =
        file:
        lib.listToAttrs (
          lib.concatMap (
            line:
            let
              m = builtins.match ''[[:space:]]*(base0[0-9A-F]):[[:space:]]*"?#?([0-9a-fA-F]{6})"?.*'' line;
            in
            lib.optional (m != null) (lib.nameValuePair (lib.elemAt m 0) (lib.toLower (lib.elemAt m 1)))
          ) (lib.splitString "\n" (builtins.readFile file))
        );

      hexDigit = c: lib.lists.findFirstIndex (d: d == c) null (lib.stringToCharacters "0123456789abcdef");
      byte = s: 16 * hexDigit (lib.substring 0 1 s) + hexDigit (lib.substring 1 1 s);
      toRgb = hex: {
        r = byte (lib.substring 0 2 hex);
        g = byte (lib.substring 2 2 hex);
        b = byte (lib.substring 4 2 hex);
      };
    in
    {
      options.stylix = {
        scheme = lib.mkOption {
          type = lib.types.path;
          default = "${inputs.base16-schemes}/base16/ayu-mirage.yaml";
          description = "A base16 scheme file (YAML), such as one from tinted-theming/schemes.";
        };
        polarity = lib.mkOption {
          type = lib.types.enum [ "dark" "light" ];
          default = "dark";
          description = "Whether the scheme is dark or light: GNOME's color-scheme follows it.";
        };
        colors = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          readOnly = true;
          description = "base00 to base0F as `rrggbb` (no #), read from the scheme.";
        };
        withHashtag = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          readOnly = true;
          description = "The same colours as `#rrggbb`.";
        };
        rgb = lib.mkOption {
          type = lib.types.attrsOf (lib.types.attrsOf lib.types.int);
          readOnly = true;
          description = "The same colours as { r; g; b; }, 0 to 255.";
        };
      };

      config.stylix = rec {
        colors = parse cfg.scheme;
        withHashtag = lib.mapAttrs (_: c: "#${c}") colors;
        rgb = lib.mapAttrs (_: toRgb) colors;
      };
    };
}
