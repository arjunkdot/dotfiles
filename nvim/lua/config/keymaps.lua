local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map({ "n", "i", "x" }, "<C-s>", "<cmd>write<cr><esc>", { desc = "Save" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<leader>|", "<C-w>v", { desc = "Split right" })
map("n", "<leader>-", "<C-w>s", { desc = "Split below" })

map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
-- Switch away first so closing a buffer keeps the split layout
map("n", "<leader>bd", "<cmd>bprevious | bdelete #<cr>", { desc = "Delete buffer" })
map("n", "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", { desc = "Delete other buffers" })

map("x", "<", "<gv")
map("x", ">", ">gv")
map("n", "<A-j>", "<cmd>move .+1<cr>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>move .-2<cr>==", { desc = "Move line up" })
map("x", "<A-j>", ":move '>+1<cr>gv=gv", { desc = "Move selection down" })
map("x", "<A-k>", ":move '<-2<cr>gv=gv", { desc = "Move selection up" })

map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

map("n", "<leader>uf", function()
  vim.g.autoformat = not vim.g.autoformat
  vim.notify("Format on save: " .. (vim.g.autoformat and "on" or "off"))
end, { desc = "Toggle format on save" })
map("n", "<leader>uh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle inlay hints" })
map("n", "<leader>uw", "<cmd>set wrap!<cr>", { desc = "Toggle wrap" })

local terminal = { buf = nil, win = nil }

local function toggle_terminal()
  if terminal.win and vim.api.nvim_win_is_valid(terminal.win) then
    vim.api.nvim_win_hide(terminal.win)
    terminal.win = nil
    return
  end

  vim.cmd("botright split")
  vim.api.nvim_win_set_height(0, math.floor(vim.o.lines * 0.25))
  if terminal.buf and vim.api.nvim_buf_is_valid(terminal.buf) then
    vim.api.nvim_win_set_buf(0, terminal.buf)
  else
    vim.cmd.terminal()
    terminal.buf = vim.api.nvim_get_current_buf()
    vim.bo[terminal.buf].buflisted = false
  end
  terminal.win = vim.api.nvim_get_current_win()
  vim.cmd.startinsert()
end

map({ "n", "t" }, "<C-/>", toggle_terminal, { desc = "Toggle terminal" })
map({ "n", "t" }, "<C-_>", toggle_terminal, { desc = "which_key_ignore" })
map("n", "<leader>ft", toggle_terminal, { desc = "Toggle terminal" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
