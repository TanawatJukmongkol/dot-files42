# Ghostty: dots/ghostty/config, then the Stylix palette (modules/style/stylix.nix).
# The palette is also what zsh's agnoster theme draws with.
{
  perSystem =
    { config, pkgs, ... }:
    let
      c = config.stylix.withHashtag;
      # Stylix's mapping of base16 onto the 16 ANSI colours.
      ansi = with c; [
        base00 base08 base0B base0A base0D base0E base0C base05
        base03 base08 base0B base0A base0D base0E base0C base07
      ];
    in
    {
      # Already in homeless.lib.launchers, so it keeps the real home.
      homeless.packages.ghostty = pkgs.ghostty;

      homeless.files.".config/ghostty/config" = pkgs.writeText "ghostty-config" (
        builtins.readFile ../../dots/ghostty/config
        + ''

          # Generated from the Stylix scheme (modules/style/stylix.nix).
          background = ${c.base00}
          foreground = ${c.base05}
          cursor-color = ${c.base05}
          selection-background = ${c.base02}
          selection-foreground = ${c.base05}
        ''
        + builtins.concatStringsSep "" (builtins.genList (i: "palette = ${toString i}=${builtins.elemAt ansi i}\n") 16)
      );
    };
}
