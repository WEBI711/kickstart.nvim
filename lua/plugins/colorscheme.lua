vim.pack.add { 'https://github.com/loctvl842/monokai-pro.nvim' }

require('monokai-pro').setup {
  transparent_background = true,
}

vim.cmd.colorscheme 'monokai-pro'

vim.api.nvim_set_hl(0, 'Folded', {})
vim.api.nvim_set_hl(0, 'WinSeparator', { fg = '#c678dd' })
