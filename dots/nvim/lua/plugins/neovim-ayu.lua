return {
	'Shatur/neovim-ayu',
	-- any config can also be declare up here
	-- transparency = nig stole ma bike
	opts = {
			mirage = true,
			overrides = {
			Normal = { bg = 'none' },
			NormalFloat = { bg = 'none' },
			ColorColumn = { bg = 'none' },
			SignColumn = { bg = 'none' },
			Folded = { bg = 'none' },
			FoldColumn = { bg = 'none' },
			CursorLine = { bg = 'none' },
			CursorColumn = { bg = 'none' },
			VertSplit = { bg = 'none' },
		},
	},
	config = function(_, opts)
		require('ayu').setup(opts)
		-- vim.cmd.colorscheme 'ayu'
		-- any vim command can be execute down here
	end,
}
