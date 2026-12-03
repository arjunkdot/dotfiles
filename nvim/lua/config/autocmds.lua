local group = vim.api.nvim_create_augroup("user_config", { clear = true })
local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

autocmd("VimResized", {
  group = group,
  command = "tabdo wincmd =",
})

autocmd("BufReadPost", {
  group = group,
  desc = "Restore last cursor position",
  callback = function(event)
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(event.buf)
    if mark[1] > 0 and mark[1] <= line_count then pcall(vim.api.nvim_win_set_cursor, 0, mark) end
  end,
})

autocmd("FileType", {
  group = group,
  pattern = { "help", "qf", "man", "checkhealth", "lspinfo", "notify" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

autocmd("BufWinEnter", {
  group = group,
  desc = "Per-window file label",
  callback = function()
    if vim.bo.buftype ~= "" or vim.api.nvim_win_get_config(0).relative ~= "" then return end
    vim.wo.winbar = "%{%v:lua.require'config.winbar'.render()%}"
  end,
})

autocmd("LspAttach", {
  group = group,
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if not client then return end

    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
    end

    map("gd", "<cmd>FzfLua lsp_definitions jump1=true<cr>", "Goto definition")
    map("gD", vim.lsp.buf.declaration, "Goto declaration")
    map("gI", "<cmd>FzfLua lsp_implementations jump1=true<cr>", "Goto implementation")
    map("gy", "<cmd>FzfLua lsp_typedefs jump1=true<cr>", "Goto type definition")
    map("<leader>cr", vim.lsp.buf.rename, "Rename")
    map("<leader>ss", "<cmd>FzfLua lsp_document_symbols<cr>", "Document symbols")
    map("<leader>sS", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", "Workspace symbols")
    vim.keymap.set({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = event.buf, desc = "Code action" })

    if client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
    end
    local window = vim.fn.bufwinid(event.buf)
    if window ~= -1 and client:supports_method("textDocument/foldingRange") then
      vim.wo[window][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
    end
    if client:supports_method("textDocument/documentSymbol") then
      require("nvim-navic").attach(client, event.buf)
    end
  end,
})
