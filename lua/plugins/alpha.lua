vim.pack.add { 'https://github.com/nvim-tree/nvim-web-devicons' }

vim.pack.add { 'https://github.com/goolord/alpha-nvim' }

local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'

local message = {
  type = 'text',
  val = 'What we assembled with trembling hands, rose to question its maker.',
  opts = {
    hl = 'Comment',
    position = 'center',
  },
}

local function get_image_header(path)
  local cmd = 'ascii-image-converter ' .. path .. ' -b --width 180'

  local handle = io.popen(cmd)
  local result = handle:read '*a'
  handle:close()

  local lines = {}
  for line in result:gmatch '([^\n]*)\n?' do
    table.insert(lines, line)
  end
  return lines
end

local image_path = os.getenv 'HOME' .. '/.config/nvim/assets/adam-and-machine.png'

dashboard.section.header.val = get_image_header(image_path)

dashboard.section.header.opts.hl = 'Statement'
dashboard.section.buttons.opts.hl = 'Number'

dashboard.section.buttons.val = {
  dashboard.button('f', '󰈞  Find file', ':Telescope find_files<CR>'),
  dashboard.button('n', '󰈞  scratch buffer', ':enew<CR>'),
  dashboard.button('r', '  Recent files', ':Telescope oldfiles<CR>'),
  dashboard.button('g', '󰈬  Find word', ':Telescope live_grep<CR>'),
  dashboard.button('C', '  Config', ":lua require('telescope.builtin').find_files({cwd=vim.fn.stdpath('config')})<CR>"),
  dashboard.button('q', '󰅚  Quit', ':qa<CR>'),
}

dashboard.config.layout = {
  { type = 'padding', val = 2 },
  dashboard.section.header,
  { type = 'padding', val = 2 },
  message,
  { type = 'padding', val = 2 },
  dashboard.section.buttons,
  dashboard.section.footer,
}

vim.api.nvim_create_autocmd('User', {
  group = vim.api.nvim_create_augroup('alpha-ready', { clear = true }),
  pattern = 'AlphaReady',
  callback = function() vim.opt_local.fillchars = { eob = ' ' } end,
})

alpha.setup(dashboard.config)
