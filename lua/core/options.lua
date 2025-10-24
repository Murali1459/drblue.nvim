vim.opt.nu = true

vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true

vim.o.winborder = 'rounded'

vim.diagnostic.config({
    virtual_lines = {
		current_line = true,
	},
    severity_sort = true,
    update_in_insert = true,
})
