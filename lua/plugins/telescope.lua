return {
	{
		'nvim-telescope/telescope.nvim',
		tag = '0.1.8',
		cmd = 'Telescope',
		dependencies = { 
			'nvim-lua/plenary.nvim',
			{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
		},
	keys = {
		-- File Navigation
		{ '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Find files' },
		{ '<leader>fg', '<cmd>Telescope live_grep<cr>', desc = 'Live grep' },
		{ '<leader>fb', '<cmd>Telescope buffers<cr>', desc = 'Buffers' },
		{ '<leader>fr', '<cmd>Telescope oldfiles<cr>', desc = 'Recent files' },
		{ '<leader>fw', '<cmd>Telescope grep_string<cr>', desc = 'Grep word under cursor' },
		
		-- LSP Integration
		{ '<leader>lr', '<cmd>Telescope lsp_references<cr>', desc = 'LSP References' },
		{ '<leader>ld', '<cmd>Telescope lsp_definitions<cr>', desc = 'LSP Definitions' },
		{ '<leader>ls', '<cmd>Telescope lsp_document_symbols<cr>', desc = 'LSP Document Symbols' },
		{ '<leader>lw', '<cmd>Telescope lsp_workspace_symbols<cr>', desc = 'LSP Workspace Symbols' },
		{ '<leader>lD', '<cmd>Telescope diagnostics<cr>', desc = 'LSP Diagnostics' },
		
		-- Git
		{ '<leader>gc', '<cmd>Telescope git_commits<cr>', desc = 'Git commits' },
		{ '<leader>gs', '<cmd>Telescope git_status<cr>', desc = 'Git status' },
		{ '<leader>gb', '<cmd>Telescope git_branches<cr>', desc = 'Git branches' },
		{ '<leader>gf', '<cmd>Telescope git_files<cr>', desc = 'Git files' },
		
		-- Utility
		{ '<leader>fh', '<cmd>Telescope help_tags<cr>', desc = 'Help tags' },
		{ '<leader>f.', '<cmd>Telescope resume<cr>', desc = 'Resume last picker' },
		{ '<leader>ft', '<cmd>Telescope colorscheme<cr>', desc = 'Colorschemes' },
		{ '<leader>fk', '<cmd>Telescope keymaps<cr>', desc = 'Keymaps' },
	},
	config = function()
		local telescope = require('telescope')
		
		telescope.setup({
			defaults = {
				file_ignore_patterns = { "node_modules", ".git/" },
				mappings = {
					i = {
						["<C-j>"] = "move_selection_next",
						["<C-k>"] = "move_selection_previous",
					},
				},
			},
			pickers = {
				colorscheme = {
					enable_preview = true,
				},
			},
		})
		
		-- Load fzf extension
		telescope.load_extension('fzf')
	end,
	},
	
	-- Separate plugin for ui-select to load on LSP attach
	{
		'nvim-telescope/telescope-ui-select.nvim',
		event = 'LspAttach',
		config = function()
			require('telescope').setup({
				extensions = {
					['ui-select'] = {
						require('telescope.themes').get_dropdown(),
					},
				},
			})
			require('telescope').load_extension('ui-select')
		end,
	},
}

