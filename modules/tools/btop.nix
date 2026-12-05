# btop (the host's). Settings changed in btop's menu are not saved: change
# dots/btop/btop.conf instead. btop.log stays writable next to it.
# Its colours come from the Stylix scheme (modules/style/stylix.nix).
{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      c = config.stylix.withHashtag;
    in
    {
      homeless.files.".config/btop/btop.conf" = pkgs.writeText "btop.conf" (
        lib.replaceStrings
          [ ''color_theme = "/usr/share/btop/themes/ayu.theme"'' ]
          [ ''color_theme = "stylix"'' ]
          (builtins.readFile ../../dots/btop/btop.conf)
      );

      homeless.files.".config/btop/themes/stylix.theme".text = with c; ''
        # Generated from the Stylix scheme (modules/style/stylix.nix).
        theme[main_bg]="${base00}"
        theme[main_fg]="${base05}"
        theme[title]="${base05}"
        theme[hi_fg]="${base0D}"
        theme[selected_bg]="${base01}"
        theme[selected_fg]="${base0D}"
        theme[inactive_fg]="${base04}"
        theme[graph_text]="${base06}"
        theme[meter_bg]="${base02}"
        theme[proc_misc]="${base06}"
        theme[cpu_box]="${base0E}"
        theme[mem_box]="${base0B}"
        theme[net_box]="${base0C}"
        theme[proc_box]="${base0D}"
        theme[div_line]="${base03}"
        theme[temp_start]="${base0B}"
        theme[temp_mid]="${base0A}"
        theme[temp_end]="${base08}"
        theme[cpu_start]="${base0B}"
        theme[cpu_mid]="${base0A}"
        theme[cpu_end]="${base08}"
        theme[free_start]="${base0A}"
        theme[free_mid]="${base0B}"
        theme[free_end]="${base0C}"
        theme[cached_start]="${base0C}"
        theme[cached_mid]="${base0D}"
        theme[cached_end]="${base0E}"
        theme[available_start]="${base08}"
        theme[available_mid]="${base09}"
        theme[available_end]="${base0A}"
        theme[used_start]="${base0B}"
        theme[used_mid]="${base0A}"
        theme[used_end]="${base08}"
        theme[download_start]="${base0B}"
        theme[download_mid]="${base0C}"
        theme[download_end]="${base0D}"
        theme[upload_start]="${base0E}"
        theme[upload_mid]="${base0F}"
        theme[upload_end]="${base08}"
        theme[process_start]="${base0B}"
        theme[process_mid]="${base0A}"
        theme[process_end]="${base08}"
      '';
    };
}
