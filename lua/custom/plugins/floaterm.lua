vim.pack.add { 'https://github.com/nvzone/volt' }
vim.pack.add { 'https://github.com/nvzone/floaterm' }
require('floaterm').setup {
  border = true,
  size = { h = 95, w = 85 },

  -- to use, make this func(buf)
  mappings = { sidebar = nil,
    term = function(buf) vim.keymap.set('t', '<C-n>', '<cmd>FloatermToggle<CR>', { buffer = buf, desc = 'Close floaterm' }) end
  },

  -- Default sets of terminals you'd like to open
  terminals = {
    -- cmd can be function too
    { name = 'lazygit', cmd = 'lazygit' },
    { name = 'lazydocker', cmd = 'lazydocker' },
  },
}

-- Keymap to toggle
vim.keymap.set('n', '<C-n>', '<cmd>FloatermToggle<CR>', { desc = 'Toggle [F]loaterm' })
