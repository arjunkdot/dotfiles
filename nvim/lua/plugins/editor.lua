return {
  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    keys = {
      { "<leader><space>", "<cmd>FzfLua files<cr>", desc = "Find files" },
      { "<leader>/", "<cmd>FzfLua live_grep<cr>", desc = "Grep" },
      { "<leader>,", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Files" },
      { "<leader>fr", "<cmd>FzfLua oldfiles cwd_only=true<cr>", desc = "Recent files" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
      { "<leader>fc", "<cmd>FzfLua files cwd=~/.config/nvim<cr>", desc = "Config files" },
      { "<leader>sg", "<cmd>FzfLua live_grep<cr>", desc = "Grep" },
      { "<leader>sw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word" },
      { "<leader>sw", "<cmd>FzfLua grep_visual<cr>", mode = "x", desc = "Grep selection" },
      { "<leader>sh", "<cmd>FzfLua helptags<cr>", desc = "Help" },
      { "<leader>sk", "<cmd>FzfLua keymaps<cr>", desc = "Keymaps" },
      { "<leader>sd", "<cmd>FzfLua diagnostics_document<cr>", desc = "Buffer diagnostics" },
      { "<leader>sD", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "Workspace diagnostics" },
      { "<leader>sr", "<cmd>FzfLua resume<cr>", desc = "Resume search" },
      { "<leader>gs", "<cmd>FzfLua git_status<cr>", desc = "Git status" },
      { "<leader>gc", "<cmd>FzfLua git_commits<cr>", desc = "Git log" },
    },
    opts = {
      "default-title",
      winopts = { height = 0.85, width = 0.85, preview = { layout = "flex" } },
      files = { cwd_prompt = false },
    },
    init = function()
      -- Route vim.ui.select (code actions etc.) through fzf-lua, loading it on first use
      vim.ui.select = function(...)
        require("fzf-lua").register_ui_select()
        return vim.ui.select(...)
      end
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { virt_text_pos = "eol", delay = 300 },
      current_line_blame_formatter = function(_, blame)
        local relative = require("gitsigns.util").get_relative_time(tonumber(blame.author_time))
        return {
          { string.format(" %s, %s - %s", blame.author, relative, blame.summary), "GitSignsCurrentLineBlame" },
        }
      end,
      on_attach = function(buffer)
        local gitsigns = require("gitsigns")

        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = buffer, desc = desc })
        end

        map("n", "]h", function()
          gitsigns.nav_hunk("next")
        end, "Next hunk")
        map("n", "[h", function()
          gitsigns.nav_hunk("prev")
        end, "Prev hunk")
        map("n", "<leader>gp", gitsigns.preview_hunk_inline, "Preview hunk")
        map("n", "<leader>gr", gitsigns.reset_hunk, "Reset hunk")
        map("n", "<leader>gb", gitsigns.blame_line, "Blame line")
        map("n", "<leader>gB", gitsigns.blame, "Blame buffer")
        map("n", "<leader>gd", gitsigns.diffthis, "Diff this")
      end,
    },
  },

  -- VS Code-style inline conflict resolution
  {
    "akinsho/git-conflict.nvim",
    version = "*",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      default_mappings = false,
      -- plugin's own toggle uses the deprecated vim.diagnostic.disable
      disable_diagnostics = false,
      highlights = { current = "ConflictCurrent", incoming = "ConflictIncoming" },
    },
    config = function(_, opts)
      -- VS Code-like green (current) / blue (incoming); theme Diff* bgs can be too faint
      local function set_conflict_highlights()
        vim.api.nvim_set_hl(0, "ConflictCurrent", { bg = "#2F5240" })
        vim.api.nvim_set_hl(0, "ConflictIncoming", { bg = "#264766" })
      end
      set_conflict_highlights()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = set_conflict_highlights })

      require("git-conflict").setup(opts)

      vim.api.nvim_create_autocmd("User", {
        pattern = "GitConflictResolved",
        callback = function()
          vim.diagnostic.enable(true, { bufnr = vim.api.nvim_get_current_buf() })
        end,
      })

      vim.api.nvim_create_autocmd("User", {
        pattern = "GitConflictDetected",
        callback = function()
          local buffer = vim.api.nvim_get_current_buf()
          vim.diagnostic.enable(false, { bufnr = buffer })

          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = buffer, desc = desc })
          end

          map("<leader>co", "<Plug>(git-conflict-ours)", "Accept current")
          map("<leader>ct", "<Plug>(git-conflict-theirs)", "Accept incoming")
          map("<leader>cb", "<Plug>(git-conflict-both)", "Accept both")
          map("<leader>c0", "<Plug>(git-conflict-none)", "Accept none")
          map("]x", "<Plug>(git-conflict-next-conflict)", "Next conflict")
          map("[x", "<Plug>(git-conflict-prev-conflict)", "Prev conflict")
        end,
      })
    end,
    keys = {
      { "<leader>gx", "<cmd>GitConflictListQf<cr>", desc = "List conflicts" },
    },
  },

  -- 3-way merge editor
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>gm", "<cmd>DiffviewOpen<cr>", desc = "Merge / diff view" },
      { "<leader>gM", "<cmd>DiffviewClose<cr>", desc = "Close diff view" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = { merge_tool = { layout = "diff3_mixed", disable_diagnostics = true } },
    },
  },

  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },
  {
    "nvim-mini/mini.surround",
    event = "VeryLazy",
    opts = {
      mappings = { add = "gsa", delete = "gsd", replace = "gsr", find = "", find_left = "", highlight = "" },
    },
  },
  { "folke/ts-comments.nvim", event = "VeryLazy", opts = {} },
  { "NMAC427/guess-indent.nvim", event = "BufReadPre", opts = {} },
}
