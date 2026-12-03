local M = {}

function M.render()
  local buf = vim.api.nvim_win_get_buf(vim.g.statusline_winid or 0)
  local name = vim.api.nvim_buf_get_name(buf)
  if name == "" then return "" end

  local file = vim.fn.fnamemodify(name, ":t")
  local icon, icon_hl = require("nvim-web-devicons").get_icon(file, nil, { default = true })
  local modified = vim.bo[buf].modified and " " .. vim.fn.nr2char(0x25CF) or ""

  return string.format(" %%#%s#%s %%*%s%s ", icon_hl, icon, file, modified)
end

return M
