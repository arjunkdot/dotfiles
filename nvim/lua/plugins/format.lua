local web = { "biome", "prettierd", stop_after_first = true }

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format()
        end,
        mode = { "n", "x" },
        desc = "Format",
      },
    },
    opts = {
      default_format_opts = { lsp_format = "fallback" },
      formatters_by_ft = {
        lua = { "stylua" },
        python = function(bufnr)
          if require("conform").get_formatter_info("ruff_format", bufnr).available then
            return { "ruff_fix", "ruff_format", "ruff_organize_imports" }
          else
            return { "isort", "black" }
          end
        end,
        javascript = web,
        javascriptreact = web,
        typescript = web,
        typescriptreact = web,
        json = web,
        jsonc = web,
        css = web,
        html = { "prettierd" },
        scss = { "prettierd" },
        yaml = { "prettierd" },
        markdown = { "prettierd" },
        php = { "pint" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        rust = { "rustfmt" },
        zig = { "zigfmt" },
        sh = { "shfmt" },
        bash = { "shfmt" },
      },
      -- Biome only where the project opts in; otherwise prettier picks it up
      formatters = { biome = { require_cwd = true } },
      format_on_save = function()
        if not vim.g.autoformat then return end

        return { timeout_ms = 1000 }
      end,
    },
  },
}
