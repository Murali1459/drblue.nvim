return {
	{
		'mason-org/mason.nvim',
		config = function()
			require('mason').setup()
		end,
	},
	{
		'mason-org/mason-lspconfig.nvim',
		dependencies = {
			'mason-org/mason.nvim',
			'neovim/nvim-lspconfig',
			'saghen/blink.cmp',
		},
		config = function()
			local mason_lspconfig = require('mason-lspconfig')
			
			-- Get capabilities from blink.cmp
			local capabilities = require('blink.cmp').get_lsp_capabilities()
			
			-- Ensure labelDetails is supported
			capabilities.textDocument.completion.completionItem.labelDetailsSupport = true

			-- Initialize mason-lspconfig
			mason_lspconfig.setup({
				automatic_installation = true,
				handlers = {
					function(server_name)
						require("lspconfig")[server_name].setup({
							capabilities = capabilities,
						})
					end
				}
			})
		end,
	},
	}
