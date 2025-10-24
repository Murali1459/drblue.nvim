return {
	"nvim-tree/nvim-tree.lua",
	version = "*",
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>e", ":NvimTreeToggle<CR>", desc = "Toggle NvimTree" },
	},
	config = function()
		require("nvim-tree").setup({
			renderer = {
				icons = {
					show = {
						git = false,
					}
				},
				highlight_git = true,
			},
			update_focused_file = {
				enable = true,
				update_cwd = false,
			},
			view = {
				adaptive_size = true,
			},
			respect_buf_cwd = true,
		})
		vim.cmd [[
		highlight NvimTreeGitDirty   guifg=#E5C07B   gui=NONE   
		highlight NvimTreeGitStaged  guifg=#98C379   gui=NONE   
		highlight NvimTreeGitMerge   guifg=#E06C75   gui=NONE   
		highlight NvimTreeGitRenamed guifg=#61AFEF   gui=NONE   
		highlight NvimTreeGitNew     guifg=#56B6C2   gui=NONE   
		highlight NvimTreeGitDeleted guifg=#BE5046   gui=NONE   
		highlight NvimTreeGitIgnored guifg=#7F848E   gui=NONE   
		]]
	end,
}
