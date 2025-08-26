return {
	"catppuccin/nvim",
	knamr = "catppuccin",
	lazy = true,
	config = function()
		require("catppuccin").setup({ flavour = "mocha", transparent_background = true })
	end,
}
