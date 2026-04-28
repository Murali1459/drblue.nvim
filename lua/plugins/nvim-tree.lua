return {
	"nvim-tree/nvim-tree.lua",
	version = "*",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle NvimTree" },
	},
	init = function()
		-- Disable netrw
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1
		
		-- Auto-open nvim-tree when opening a directory
		vim.api.nvim_create_autocmd("VimEnter", {
			callback = function(data)
				local directory = vim.fn.isdirectory(data.file) == 1
				if directory then
					vim.cmd.cd(data.file)
					require("nvim-tree.api").tree.open()
				end
			end,
		})
	end,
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
			filesystem_watchers = {
				enable = true,
			},
		})
		local highlights = {
			NvimTreeGitDirty = '#E5C07B',
			NvimTreeGitStaged = '#98C379',
			NvimTreeGitMerge = '#E06C75',
			NvimTreeGitRenamed = '#61AFEF',
			NvimTreeGitNew = '#56B6C2',
			NvimTreeGitDeleted = '#BE5046',
			NvimTreeGitIgnored = '#7F848E',
		}
		for group, color in pairs(highlights) do
			vim.api.nvim_set_hl(0, group, { fg = color })
		end
	end,
}
