local c = require("sable").colors()

local function mode(accent)
  return {
    a = { fg = c.bg, bg = accent, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_highlight },
    c = { fg = c.fg_dim, bg = c.bg_dark },
  }
end

return {
  normal = mode(c.fg),
  insert = mode(c.blue),
  visual = mode(c.purple),
  replace = mode(c.red),
  command = mode(c.amber),
  terminal = mode(c.teal),
  inactive = {
    a = { fg = c.fg_muted, bg = c.bg_dark },
    b = { fg = c.fg_muted, bg = c.bg_dark },
    c = { fg = c.fg_muted, bg = c.bg_dark },
  },
}
