return {
	'rebelot/heirline.nvim',
	event = 'VeryLazy',
	config = function()
		local utils = require('heirline.utils')
		
	local colors = {
		normal = utils.get_highlight('Function').fg or '#81A1C1',
		insert = utils.get_highlight('String').fg or '#A3BE8C',
		visual = utils.get_highlight('Special').fg or '#B48EAD',
		command = utils.get_highlight('Constant').fg or '#EBCB8B',
		replace = utils.get_highlight('DiagnosticError').fg or '#BF616A',
		bg = 'none',
		fg = utils.get_highlight('StatusLine').fg or '#D8DEE9',
		modified = utils.get_highlight('String').fg or '#A3BE8C',
		error = utils.get_highlight('DiagnosticError').fg or '#BF616A',
		warn = utils.get_highlight('DiagnosticWarn').fg or '#EBCB8B',
		info = utils.get_highlight('DiagnosticInfo').fg or '#88C0D0',
		hint = utils.get_highlight('DiagnosticHint').fg or '#81A1C1',
		macro = utils.get_highlight('Macro').fg or '#D08770',
		treesitter = utils.get_highlight('String').fg or '#A3BE8C',
	}

		local statusline = {
		-- Mode
		{
			provider = function()
				local mode = vim.fn.mode(1):sub(1, 1)
				local modes = { n = 'N', i = 'I', v = 'V', V = 'V', ['\22'] = 'V', c = 'C', t = 'T', R = 'R' }
				return ' ' .. (modes[mode] or mode) .. ' '
			end,
			hl = function()
				local mode = vim.fn.mode(1):sub(1, 1)
				local mode_colors = { i = 'insert', v = 'visual', c = 'command', R = 'replace' }
				return { fg = 'bg', bg = mode_colors[mode] or 'normal', bold = true }
			end,
		},
		-- Macro Recording
		{
			provider = function()
				local recording = vim.fn.reg_recording()
				if recording ~= '' then
					return ' 󰑊 @' .. recording .. ' '
				end
				return ''
			end,
			hl = { fg = 'macro', bold = true },
		},
		-- Filename
		{ provider = ' %f' },
		-- Modified flag
		{ provider = ' %m', hl = { fg = 'modified' } },
		-- File type
		{
			provider = function()
				local ft = vim.bo.filetype
				if ft ~= '' then
					return ' [' .. ft .. ']'
				end
				return ''
			end,
			hl = { fg = 'visual' },
		},
		-- Git branch
		{
			provider = function()
				local status = vim.b.gitsigns_status_dict
				if status and status.head then
					return ' 󰊢 ' .. status.head .. ' '
				end
				return ''
			end,
			hl = { fg = 'visual' },
		},
		-- LSP Diagnostics
		{
			provider = function()
				local errors = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
				local warnings = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
				local hints = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT })
				local info = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.INFO })
				
			local parts = {}
			if errors > 0 then table.insert(parts, ' ' .. errors) end
			if warnings > 0 then table.insert(parts, ' ' .. warnings) end
			if hints > 0 then table.insert(parts, '󰌶 ' .. hints) end
			if info > 0 then table.insert(parts, ' ' .. info) end
				
				if #parts > 0 then
					return table.concat(parts, ' ') .. ' '
				end
				return ''
			end,
		},
		-- Right align
		{ provider = '%=' },
		-- Treesitter
		{
			provider = function()
				if vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] then
					return ' '
				end
				return ''
			end,
			hl = { fg = 'treesitter' },
		},
		-- LSP
		{
			provider = function()
				local names = {}
				for _, server in pairs(vim.lsp.get_clients({ bufnr = 0 })) do
					table.insert(names, server.name)
				end
				if #names > 0 then
					return '[' .. table.concat(names, ' ') .. '] '
				end
				return ''
			end,
			hl = { fg = 'insert' },
		},
		-- Position
		{ provider = ' %l:%c ' },
		-- Scrollbar
		{
			provider = function()
				local current_line = vim.fn.line('.')
				local total_lines = vim.fn.line('$')
				local chars = { '▁', '▂', '▃', '▄', '▅', '▆', '▇', '█' }
				local index = math.floor((current_line - 1) / total_lines * #chars) + 1
				return chars[index] or chars[#chars]
			end,
			hl = { fg = 'normal' },
		},
		}

		require('heirline').setup({
			statusline = statusline,
			opts = { colors = colors },
		})
	end,
}

