local icon = vim.fn.nr2char

return {
  {
    dir = vim.fn.stdpath("config") .. "/sable.nvim",
    name = "sable.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("sable").setup({ style = "dark" })
      vim.cmd.colorscheme("sable")
    end,
  },

  { "nvim-tree/nvim-web-devicons" },

  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "File tree" },
      { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal file in tree" },
    },
    opts = {
      hijack_cursor = true,
      sync_root_with_cwd = true,
      update_focused_file = { enable = true },
      view = { width = 32 },
      renderer = {
        group_empty = true,
        root_folder_label = ":~:s?$?/..?",
        indent_markers = { enable = false },
        icons = { git_placement = "after" },
      },
      filters = { dotfiles = false, git_ignored = false },
      diagnostics = { enable = true, show_on_dirs = true },
    },
  },

  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        numbers = function(buffer)
          return buffer.id .. "."
        end,
        separator_style = "slant",
        diagnostics = "nvim_lsp",
        always_show_bufferline = true,
        show_buffer_close_icons = true,
        offsets = {
          { filetype = "NvimTree", text = "Explorer", text_align = "center", separator = true },
        },
      },
      highlights = {
        buffer_selected = { bold = true, italic = true },
        numbers = { italic = true },
        numbers_selected = { italic = true },
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    init = function()
      -- Hide the default statusline until lualine takes over
      vim.o.statusline = " "
    end,
    opts = function()
      local function has_name()
        return vim.fn.expand("%") ~= ""
      end

      local function lsp_status()
        if #vim.lsp.get_clients({ bufnr = 0 }) == 0 then return "" end

        return icon(0xF013) .. " [LSP]"
      end

      local function breadcrumbs()
        if not package.loaded["nvim-navic"] then return "" end

        local navic = require("nvim-navic")

        return navic.is_available() and navic.get_location() or ""
      end

      return {
        options = {
          theme = "auto",
          globalstatus = true,
          component_separators = "",
          section_separators = "",
          disabled_filetypes = { statusline = { "NvimTree" } },
        },
        sections = {
          lualine_a = {
            {
              "mode",
              icon = icon(0xE62B),
              fmt = function(mode)
                return mode:sub(1, 1)
              end,
            },
          },
          lualine_b = {},
          lualine_c = {
            {
              function()
                return vim.fn.expand("%:~:h") .. "/"
              end,
              icon = icon(0xF07B),
              cond = has_name,
              color = "Directory",
            },
            { "filetype", icon_only = true, padding = { left = 1, right = 0 }, cond = has_name },
            { "filename", path = 0, symbols = { modified = icon(0x25CF), readonly = icon(0xF023) } },
            { "branch", icon = icon(0xE725), color = "Special" },
            { "diff" },
            "%=",
            { breadcrumbs, color = "Comment" },
          },
          lualine_x = {
            { "diagnostics" },
            { lsp_status, color = "Function" },
            {
              "filetype",
              icons_enabled = false,
              fmt = string.upper,
            },
          },
          lualine_y = { { "%l/%L:%c" } },
          lualine_z = { "progress" },
        },
        extensions = { "nvim-tree", "fzf", "lazy", "mason" },
      }
    end,
  },

  {
    "SmiteshP/nvim-navic",
    init = function()
      vim.g.navic_silence = true
    end,
    opts = { separator = " " .. icon(0x2192) .. " ", depth_limit = 4 },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = icon(0x2502) },
      scope = { show_start = false, show_end = false },
      exclude = { filetypes = { "help", "lazy", "mason", "NvimTree" } },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      spec = {
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>q", group = "quit" },
        { "<leader>s", group = "search" },
        { "<leader>u", group = "toggle" },
      },
    },
  },
}
