-- vim configs 
vim.cmd("set noexpandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set nu")

-- This config is read-only (homeless-mgr builds it into nvim): what lazy.nvim and LazyVim
-- write goes to ~/.local/share/nvim instead.
vim.g.lazyvim_json = vim.fn.stdpath("data") .. "/lazyvim.json"

-- load lazy vim
require("config.lazy")
