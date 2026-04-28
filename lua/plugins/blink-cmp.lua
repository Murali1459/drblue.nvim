return {
	'saghen/blink.cmp',
	dependencies = 'rafamadriz/friendly-snippets',
	version = '*',
	event = 'InsertEnter',
	opts = {
		keymap = { preset = 'default' },

		appearance = {
			use_nvim_cmp_as_default = true,
			nerd_font_variant = 'mono'
		},

		sources = {
			default = { 'lsp', 'path', 'snippets', 'buffer' },
			providers = {
				lsp = {
					name = 'LSP',
					module = 'blink.cmp.sources.lsp',
				},
			},
		},

		completion = {
			accept = {
				auto_brackets = {
					enabled = true,
				},
			},
			menu = {
				border = 'rounded',
				winhighlight = 'Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection,Search:None',
				draw = {
					treesitter = { 'lsp' },
					columns = { 
						{ "kind_icon" },
						{ "label", "label_description", gap = 1 },
						{ "kind", "source_name" }
					},
				},
			},
			documentation = {
				auto_show = true,
				window = {
					border = 'rounded',
					winhighlight = 'Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,CursorLine:BlinkCmpDocCursorLine,Search:None',
				},
			},
		},

		signature = {
			enabled = true
		},
	},
	opts_extend = { "sources.default" }
}

