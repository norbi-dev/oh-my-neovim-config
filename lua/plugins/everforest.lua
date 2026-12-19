return {
	{
		"sainnhe/everforest",
		-- Load eagerly before other plugins since it's a colorscheme
		priority = 1000,
		lazy = false,
		keys = {
			{
				"<leader>uF",
				function()
					vim.g.everforest_dim_inactive_windows = 1 - vim.g.everforest_dim_inactive_windows
					vim.cmd.colorscheme("everforest")
				end,
				desc = "Toggle inactive window dimming",
			},
		},
		config = function()
			-- everforest uses vim globals, not a Lua setup() call
			vim.opt.background = "dark"

			-- Contrast level: 'hard', 'medium' (default), or 'soft'
			vim.g.everforest_background = "hard"

			-- Enable italics (requires an italic-capable font/terminal)
			vim.g.everforest_enable_italic = true

			-- Better performance (loads highlight groups on demand)
			vim.g.everforest_better_performance = 1

			-- Brighter line numbers and indent guides than the default
			vim.g.everforest_ui_contrast = "high"

			-- Inline diagnostics in their severity colour, not the same grey as comments
			vim.g.everforest_diagnostic_virtual_text = "colored"

			-- Inactive windows get a darker background (NormalNC); <leader>uF toggles it
			vim.g.everforest_dim_inactive_windows = 1

			-- Fixes for text that stays hard to read (contrast against bg0 #272e33 in comments)
			vim.api.nvim_create_autocmd("ColorScheme", {
				pattern = "everforest",
				callback = function()
					local hl = vim.api.nvim_set_hl
					-- grey1 italics were 4.2:1; grey2 is 5.7:1
					hl(0, "Comment", { fg = "#9da9a0", italic = true })
					hl(0, "@comment", { link = "Comment" })
					-- inlay hints and split lines were 1.7-2:1, nearly invisible
					hl(0, "LspInlayHint", { fg = "#859289", bg = "#2e383c" })
					hl(0, "WinSeparator", { fg = "#7a8478" })
					-- DiffText was dark text on bright blue and glared; a muted blue keeps syntax colours
					hl(0, "DiffText", { bg = "#41596a" })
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
