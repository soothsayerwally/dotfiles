-- set leader key to space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- mini files
vim.keymap.set('n', '-', function()
  local buf_name = vim.api.nvim_buf_get_name(0)
  local path = vim.uv.fs_stat(buf_name) and buf_name or vim.fn.getcwd()
  MiniFiles.open(path)
end, { desc = 'Open mini.files at current file' })

-- open at cwd
vim.keymap.set('n', '<leader>-', function()
  MiniFiles.open(vim.uv.cwd(), false)
end, { desc = 'Open mini.files at root (cwd)' })

-- errors
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show full LSP diagnostic' })


