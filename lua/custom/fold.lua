-- Fold text: the folded line with its normal colors, then "... N lines"
local M = {}

-- Helpers are defined at the bottom of the file
local highlighted_line_chunks, treesitter_highlights_for_line, group_into_chunks

function M.foldtext()
  local first_line = vim.v.foldstart
  local line_count = vim.v.foldend - vim.v.foldstart + 1

  local chunks = highlighted_line_chunks(first_line)
  table.insert(chunks, { ' ... ' .. line_count .. ' lines', 'Comment' })
  return chunks
end

-- Helpers

-- Split a line into { text, highlight } pieces using treesitter colors
function highlighted_line_chunks(lnum)
  local text = vim.fn.getline(lnum)
  local highlight_by_col = treesitter_highlights_for_line(lnum, #text)
  return group_into_chunks(text, highlight_by_col)
end

function treesitter_highlights_for_line(lnum, line_length)
  local highlight_by_col = {}
  local ok, parser = pcall(vim.treesitter.get_parser, 0)
  if not ok or not parser then return highlight_by_col end

  local query = vim.treesitter.query.get(parser:lang(), 'highlights')
  if not query then return highlight_by_col end

  local row = lnum - 1
  local tree = parser:parse()[1]
  for id, node in query:iter_captures(tree:root(), 0, row, row + 1) do
    local start_row, start_col, end_row, end_col = node:range()
    if start_row < row then start_col = 0 end
    if end_row > row then end_col = line_length end
    for col = start_col, end_col - 1 do
      highlight_by_col[col] = '@' .. query.captures[id]
    end
  end
  return highlight_by_col
end

function group_into_chunks(text, highlight_by_col)
  local tab = string.rep(' ', vim.bo.tabstop)
  local chunks = {}
  for col = 0, #text - 1 do
    local char = text:sub(col + 1, col + 1):gsub('\t', tab)
    local highlight = highlight_by_col[col] or 'Normal'
    local last = chunks[#chunks]
    if last and last[2] == highlight then
      last[1] = last[1] .. char
    else
      table.insert(chunks, { char, highlight })
    end
  end
  return chunks
end

return M
