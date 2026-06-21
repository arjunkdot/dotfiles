-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Always show the file tree on startup (keeps focus in the editor window).
vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("kadalas_neotree_open", { clear = true }),
  callback = function()
    -- skip if launched on a directory (LazyVim already opens the tree) or in diff mode
    if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
      return
    end
    if vim.o.diff then
      return
    end
    pcall(function()
      require("neo-tree.command").execute({ action = "show", source = "filesystem" })
    end)
  end,
})

