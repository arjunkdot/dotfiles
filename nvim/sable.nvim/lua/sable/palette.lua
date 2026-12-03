-- Vercel / Geist inspired palettes.
-- Every highlight group refers to these semantic names, so tweak here
-- (or via `on_colors` in setup) and the whole theme follows.
local M = {}

M.dark = {
  none = "NONE",

  -- surfaces
  bg = "#0A0A0A", -- geist background-100
  bg_dark = "#000000", -- geist background-200 / sidebars
  bg_float = "#111111",
  bg_highlight = "#1A1A1A", -- cursorline
  bg_visual = "#10233D",
  bg_search = "#0A3A6B",
  bg_popup_sel = "#1F1F1F",
  border = "#2E2E2E",
  border_strong = "#454545",

  -- text
  fg = "#EDEDED",
  fg_dim = "#A1A1A1",
  fg_muted = "#878787",
  comment = "#8F8F8F",
  line_nr = "#454545",
  indent = "#1F1F1F",
  indent_scope = "#454545",
  nontext = "#2E2E2E",

  -- accents (geist *-900 in dark)
  blue = "#52A8FF",
  blue_strong = "#0070F3",
  purple = "#C472FB",
  pink = "#FF4D8D",
  red = "#FF6166",
  amber = "#FFB224",
  green = "#62C073",
  teal = "#0AC7B4",

  -- git
  git_add = "#62C073",
  git_change = "#52A8FF",
  git_delete = "#FF6166",
}

M.light = {
  none = "NONE",

  bg = "#FFFFFF",
  bg_dark = "#FAFAFA",
  bg_float = "#FFFFFF",
  bg_highlight = "#F5F5F5",
  bg_visual = "#D6E9FF",
  bg_search = "#B3D4FF",
  bg_popup_sel = "#EBEBEB",
  border = "#EBEBEB",
  border_strong = "#C9C9C9",

  fg = "#171717",
  fg_dim = "#4D4D4D",
  fg_muted = "#666666",
  comment = "#6F6F6F",
  line_nr = "#A8A8A8",
  indent = "#EBEBEB",
  indent_scope = "#A8A8A8",
  nontext = "#D4D4D4",

  blue = "#0068D6",
  blue_strong = "#0070F3",
  purple = "#7D00CC",
  pink = "#C41562",
  red = "#DA2F35",
  amber = "#A35200",
  green = "#297A3A",
  teal = "#067A6E",

  git_add = "#297A3A",
  git_change = "#0068D6",
  git_delete = "#DA2F35",
}

return M
