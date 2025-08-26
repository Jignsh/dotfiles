return {
	-- Colorizer: highlight color codes in files
	{
		"norcalli/nvim-colorizer.lua",
		lazy = true,
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			require("colorizer").setup({
				"*", -- all filetypes
				css = { rgb_fn = true, hsl_fn = true, names = true },
				html = { names = true },
			}, {
				mode = "background", -- show color as text foreground
			})
		end,
	},
	-- CCC: Color picker and floating preview
}
