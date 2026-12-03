local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.laststatus = 3
opt.showmode = false
opt.cmdheight = 1
opt.pumheight = 12
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"
opt.mouse = "a"
opt.confirm = true
opt.undofile = true
opt.swapfile = false
opt.updatetime = 200
opt.timeoutlen = 300
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.shiftround = true
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldcolumn = "1"
opt.fillchars = {
  eob = " ",
  fold = " ",
  foldsep = " ",
  foldopen = vim.fn.nr2char(0xF078),
  foldclose = vim.fn.nr2char(0xF054),
}
opt.list = true
opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }
opt.completeopt = { "menu", "menuone", "noselect" }
opt.shortmess:append({ I = true, c = true })

-- Clipboard sync is slow to init on macOS, so defer it past startup
vim.schedule(function()
  opt.clipboard = "unnamedplus"
end)

vim.g.autoformat = true

-- Ensure Mason, Homebrew, and user binaries are on PATH (crucial when launched via GUI like Neovide on macOS)
local path_additions = {
  vim.fn.stdpath("data") .. "/mason/bin",
  "/opt/homebrew/bin",
  "/usr/local/bin",
  vim.fn.expand("~/.local/bin"),
  vim.fn.expand("~/.cargo/bin"),
}
for _, p in ipairs(path_additions) do
  if vim.fn.isdirectory(p) == 1 and not string.find(vim.env.PATH, p, 1, true) then
    vim.env.PATH = p .. ":" .. vim.env.PATH
  end
end

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_node_provider = 0

local icon = vim.fn.nr2char
vim.diagnostic.config({
  severity_sort = true,
  underline = true,
  update_in_insert = false,
  virtual_text = { spacing = 2, source = "if_many", prefix = icon(0x25CF) },
  float = { border = "rounded", source = "if_many" },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = icon(0xF057),
      [vim.diagnostic.severity.WARN] = icon(0xF071),
      [vim.diagnostic.severity.INFO] = icon(0xF05A),
      [vim.diagnostic.severity.HINT] = icon(0xF0335),
    },
  },
})

vim.o.guifont = "JetBrainsMono_Nerd_Font_Mono,0xProto_Nerd_Font_Mono,Symbols_Nerd_Font_Mono:h14"

if vim.g.neovide then
  vim.g.neovide_cursor_animation_length = 0
  vim.g.neovide_cursor_short_animation_length = 0
  vim.g.neovide_cursor_trail_size = 0
  vim.g.neovide_cursor_animate_in_insert_mode = false
  vim.g.neovide_cursor_animate_command_line = false
end
