vim.pack.add({"https://github.com/folke/flash.nvim.git"})
require('flash').setup({})

vim.keymap.set({ 'n', 'x', 'o' }, 's', function() require('flash').jump() end, { desc = 'Flash' })
