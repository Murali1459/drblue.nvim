-- To Toggle Line Diagnostics
local current_line_virtual_lines = false

vim.keymap.set('n', '<leader>l', function()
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

