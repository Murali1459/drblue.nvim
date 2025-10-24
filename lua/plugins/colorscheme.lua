return {
	'EdenEast/nightfox.nvim',
	opts = {
		transparent = true
	},
	config = function()
		require('nightfox').setup({
			options = {
				transparent = true
			}
		})
		vim.api.nvim_create_autocmd("ColorScheme", {
			pattern = "*",
			callback = function()

				-- Blink.cmp transparency
				vim.api.nvim_set_hl(0, "BlinkCmpMenu", { bg = "none", nocombine = true })
				vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { bg = "none", nocombine = true })
				vim.api.nvim_set_hl(0, "BlinkCmpDoc", { bg = "none", nocombine = true })
				vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { bg = "none", nocombine = true })
				vim.api.nvim_set_hl(0, "BlinkCmpDocSeparator", { bg = "none", nocombine = true })
				vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelp", { bg = "none", nocombine = true })
				vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { bg = "none", nocombine = true })
			end,
		})
		vim.cmd.colorscheme("nordfox")
	end,
}

