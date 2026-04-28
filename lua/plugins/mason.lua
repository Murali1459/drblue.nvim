return {
	{
		'mason-org/mason.nvim',
		cmd = 'Mason',
		config = function()
			require('mason').setup()
		end,
	},
	{
		'neovim/nvim-lspconfig',
		event = { 'BufReadPre', 'BufNewFile' },
		dependencies = {
			'mason-org/mason.nvim',
			'mason-org/mason-lspconfig.nvim',
			'saghen/blink.cmp',
		},
		config = function()
			-- Setup LSP keybindings when LSP attaches
			vim.api.nvim_create_autocmd('LspAttach', {
				group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
				callback = function(event)
					local map = function(keys, func, desc, mode)
						mode = mode or 'n'
						vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
					end

					map('gd', vim.lsp.buf.definition, 'Go to definition')
					map('gr', vim.lsp.buf.references, 'Find references')
					map('K', vim.lsp.buf.hover, 'Hover documentation')
					map('<leader>rn', vim.lsp.buf.rename, 'Rename')
					map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
				end,
			})

			-- Get capabilities
			local capabilities = require('blink.cmp').get_lsp_capabilities()
			
			-- Setup mason-lspconfig
			require('mason-lspconfig').setup({
				automatic_installation = true,
				handlers = {
					function(server_name)
						require('lspconfig')[server_name].setup({
							capabilities = capabilities,
						})
					end,
				},
			})
		end,
	},
	}
