# Neovim (LazyVim). Plugins, lazy-lock.json and lazyvim.json are kept in
# ~/.local/share/nvim, since the config is read-only: homeless-mgr builds it
# into the nvim command (see programs.neovim.wrap), and ~/.config/nvim is unused.
#
# Colours: mini.base16 with the Stylix scheme (modules/style/stylix.nix),
# applied after LazyVim has loaded (LazyVim's own colorscheme is turned off in
# dots/nvim/lua/config/lazy.lua). The background stays transparent, as ayu's
# overrides had it.
{ lib, ... }:
{
  perSystem =
    { config, ... }:
    {
      homeless.programs.neovim = {
        enable = true;
        config = ../../dots/nvim;
        extraLuaConfig = ''
          -- Generated from the Stylix scheme (modules/style/stylix.nix).
          local ok, base16 = pcall(require, "mini.base16")
          if ok then
            base16.setup({
              palette = {
                ${lib.concatStringsSep "\n          " (
                  lib.mapAttrsToList (k: v: ''${k} = "${v}",'') config.stylix.withHashtag
                )}
              },
              use_cterm = true,
            })
            vim.g.colors_name = "stylix"
            for _, group in ipairs({
              "Normal", "NormalFloat", "NormalNC", "ColorColumn", "SignColumn", "Folded",
              "FoldColumn", "CursorLine", "CursorColumn", "VertSplit", "WinSeparator",
              "LineNr", "CursorLineNr", "EndOfBuffer",
            }) do
              vim.api.nvim_set_hl(0, group, vim.tbl_extend("force",
                vim.api.nvim_get_hl(0, { name = group, link = false }), { bg = "none", ctermbg = "none" }))
            end
          end
        '';
      };
    };
}
