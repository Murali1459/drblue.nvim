return {
  'b0o/incline.nvim',
  event = { 'BufReadPost', 'BufNewFile' },
  config = function()
    require('incline').setup({})
  end,
}

