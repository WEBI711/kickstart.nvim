local M = {}

local unload_config_modules, module_name

function M.config()
  unload_config_modules()
  vim.cmd.source(vim.env.MYVIMRC)
  local has_file = vim.api.nvim_buf_get_name(0) ~= '' and vim.bo.buftype == ''
  if has_file and not vim.bo.modified then vim.cmd.edit() end
  vim.notify 'Config reloaded'
end

function unload_config_modules()
  local lua_dir = vim.fn.stdpath 'config' .. '/lua'
  for path, type in vim.fs.dir(lua_dir, { depth = 10 }) do
    if type == 'file' and path:match '%.lua$' then package.loaded[module_name(path)] = nil end
  end
end

function module_name(path)
  return (path:gsub('/init%.lua$', ''):gsub('%.lua$', ''):gsub('/', '.'))
end

return M
