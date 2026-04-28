-- To Toggle Line Diagnostics
local current_line_virtual_lines = true

vim.keymap.set('n', '<leader>tv', function()
	current_line_virtual_lines = not current_line_virtual_lines
	if current_line_virtual_lines then
		vim.diagnostic.config({
			virtual_lines = { current_line = true },
			severity_sort = true,
			update_in_insert = true,
		})
	else
		vim.diagnostic.config({
			virtual_lines = false,
			severity_sort = true,
			update_in_insert = true,
		})
	end
end, { desc = "Toggle virtual lines for current line" })

-- Window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to bottom window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to top window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })
