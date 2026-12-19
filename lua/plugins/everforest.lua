return {
	{
		"sainnhe/everforest",
		-- Load eagerly before other plugins since it's a colorscheme
		priority = 1000,
		lazy = false,
		config = function()
			-- everforest uses vim globals, not a Lua setup() call
			vim.opt.background = "dark"

			-- Contrast level: 'hard', 'medium' (default), or 'soft'
			vim.g.everforest_background = "hard"

			-- Enable italics (requires an italic-capable font/terminal)
			vim.g.everforest_enable_italic = true

			-- Better performance (loads highlight groups on demand)
			vim.g.everforest_better_performance = 1

			-- Everforest's DiffText is dark text on bright blue, which glares in big diffs; keep syntax colours on a muted blue
			vim.api.nvim_create_autocmd("ColorScheme", {
				pattern = "everforest",
				callback = function()
					vim.api.nvim_set_hl(0, "DiffText", { bg = "#4b6878" })
				end,
			})
		end,
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "everforest",
		},
	},
}
