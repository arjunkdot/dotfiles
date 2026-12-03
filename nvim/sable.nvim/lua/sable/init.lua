local M = {}

---@class SableConfig
M.defaults = {
  -- "dark" | "light" | nil (nil = follow vim.o.background)
  style = nil,
  transparent = false, -- don't paint the editor background
  dim_inactive = false, -- slightly darker background for unfocused windows
  sidebar_bg = true, -- darker bg for file trees / sidebars
  italics = {
    comments = true,
    keywords = false,
    parameters = false,
  },
  bold = true,
  -- tweak palette: function(colors) colors.blue = "#..." end
  on_colors = nil,
  -- tweak groups: function(hl, colors) hl.Comment = { fg = colors.fg_dim } end
  on_highlights = nil,
}

M.config = vim.deepcopy(M.defaults)

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

function M.colors(style)
  style = style or M.config.style or vim.o.background
  local c = vim.deepcopy(require("sable.palette")[style == "light" and "light" or "dark"])
  if M.config.on_colors then
    M.config.on_colors(c)
  end
  return c, style
end

function M.load(style)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true

  local c, s = M.colors(style)
  vim.o.background = s == "light" and "light" or "dark"
  vim.g.colors_name = "sable"

  local groups = require("sable.groups").get(c, M.config)
  if M.config.on_highlights then
    M.config.on_highlights(groups, c)
  end
  for name, spec in pairs(groups) do
    if type(spec) == "string" then
      spec = { link = spec }
    end
    vim.api.nvim_set_hl(0, name, spec)
  end
  require("sable.groups").terminal(c)
end

return M
