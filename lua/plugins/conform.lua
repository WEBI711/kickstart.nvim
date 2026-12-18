vim.pack.add { 'https://github.com/stevearc/conform.nvim' }

local format_on_save_filetypes = {}

require('conform').setup {
  notify_on_error = false,
  format_on_save = function(bufnr)
    if format_on_save_filetypes[vim.bo[bufnr].filetype] then return { timeout_ms = 500 } end
  end,
  default_format_opts = {
    lsp_format = 'fallback',
  },
  formatters_by_ft = {},
}

vim.keymap.set({ 'n', 'v' }, '<leader>fr', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
