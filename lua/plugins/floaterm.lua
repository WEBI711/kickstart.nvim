vim.pack.add { 'https://github.com/nvzone/volt' }
vim.pack.add { 'https://github.com/nvzone/floaterm' }
require('floaterm').setup {
  border = true,
  size = { h = 95, w = 85 },

  mappings = {
    sidebar = nil,
    term = function(buf) vim.keymap.set('t', '<C-n>', '<cmd>FloatermToggle<CR>', { buffer = buf, desc = 'Close floaterm' }) end
  },

  terminals = {
    { name = 'lazygit', cmd = 'lazygit' },
    { name = 'lazydocker', cmd = 'lazydocker' },
  },
}

vim.keymap.set('n', '<C-n>', '<cmd>FloatermToggle<CR>', { desc = 'Toggle [F]loaterm' })
