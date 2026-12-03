# sable.nvim

A Neovim colorscheme inspired by Vercel's Geist design language — true-black surfaces,
crisp grays and the Geist accent set (blue, purple, pink, amber, green, teal). Dark and light.

## Install

**lazy.nvim**

```lua
{
  "you/sable.nvim", -- or dir = "~/path/to/sable.nvim"
  lazy = false,
  priority = 1000,
  config = function()
    require("sable").setup({
      -- style = "dark",          -- "dark" | "light" | nil (follow 'background')
      -- transparent = false,
      -- dim_inactive = false,
      -- sidebar_bg = true,       -- darker bg for nvim-tree / neo-tree / trouble
      -- italics = { comments = true, keywords = false, parameters = false },
      -- on_colors = function(c) c.blue = "#3291FF" end,
      -- on_highlights = function(hl, c) hl.CursorLine = { bg = "#111111" } end,
    })
    vim.cmd.colorscheme("sable") -- or sable-dark / sable-light
  end,
}
```

Lualine: `require("lualine").setup({ options = { theme = "sable" } })`

## nvim-tree with vertical indent lines

The theme colors the tree lines (`NvimTreeIndentMarker`); nvim-tree just needs them switched on:

```lua
require("nvim-tree").setup({
  renderer = {
    root_folder_label = ":t",
    highlight_git = "name",
    highlight_opened_files = "name",
    indent_width = 2,
    indent_markers = {
      enable = true,
      inline_arrows = true,
      icons = { corner = "└", edge = "│", item = "│", bottom = "─", none = " " },
    },
    icons = {
      git_placement = "after",
      glyphs = {
        folder = { arrow_closed = "", arrow_open = "" },
        git = { unstaged = "M", staged = "S", unmerged = "", renamed = "R",
                untracked = "U", deleted = "D", ignored = "◌" },
      },
    },
  },
})
```

neo-tree draws its lines by default (`default_component_configs.indent.with_markers = true`),
colored by `NeoTreeIndentMarker`.

For vertical guides inside code, use **indent-blankline** (`IblIndent` / `IblScope`),
**mini.indentscope** or **snacks.indent** — all three are styled.

## Supported

- Core UI, legacy syntax, **Treesitter** (full `@capture` set), **LSP semantic tokens**,
  diagnostics, inlay hints, diff, spell, terminal colors
- nvim-tree, neo-tree, oil.nvim
- indent-blankline (v3 + v2), mini.indentscope, snacks.indent
- telescope, fzf-lua, snacks.picker, mini.pick
- nvim-cmp, blink.cmp, nvim-navic, aerial
- gitsigns, neogit, diffview
- lualine, bufferline, mini.statusline, mini.tabline
- which-key, noice, nvim-notify, snacks.notifier/dashboard, dashboard-nvim, alpha
- trouble, lazy.nvim, mason, flash, leap, hop, vim-illuminate
- rainbow-delimiters, treesitter-context, nvim-dap / dap-ui, render-markdown

## Palette (dark)

| Role | Hex |
|---|---|
| Background | `#0A0A0A` |
| Sidebar | `#000000` |
| Foreground | `#EDEDED` |
| Comment | `#8F8F8F` |
| Keyword | `#FF4D8D` |
| Function | `#C472FB` |
| String | `#62C073` |
| Constant / number | `#52A8FF` |
| Type | `#0AC7B4` |
| Parameter / special | `#FFB224` |
| Error | `#FF6166` |
