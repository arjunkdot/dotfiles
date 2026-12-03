local servers = {
  "vtsls",
  "eslint",
  "biome",
  "tailwindcss",
  "html",
  "cssls",
  "intelephense",
  "clangd",
  "zls",
  "rust_analyzer",
  "jsonls",
  "yamlls",
  "taplo",
  "lua_ls",
  "bashls",
  "dockerls",
  "pyright",
  "ruff",
}

-- Non-LSP tools (formatters) installed through mason
local tools = { "stylua", "prettierd", "shfmt", "clang-format", "pint", "ruff", "black", "isort" }

local typescript_settings = {
  updateImportsOnFileMove = { enabled = "always" },
  suggest = { autoImports = true, completeFunctionCalls = true },
  preferences = {
    includeCompletionsForModuleExports = true,
    includeCompletionsForImportStatements = true,
    includePackageJsonAutoImports = "auto",
    importModuleSpecifier = "non-relative",
    quotePreference = "auto",
  },
  inlayHints = {
    parameterNames = { enabled = "literals" },
    variableTypes = { enabled = false },
    functionLikeReturnTypes = { enabled = true },
    enumMemberValues = { enabled = true },
  },
}

local server_configs = {
  vtsls = {
    settings = {
      vtsls = {
        autoUseWorkspaceTsdk = true,
        experimental = { completion = { enableServerSideFuzzyMatch = true } },
      },
      typescript = typescript_settings,
      javascript = typescript_settings,
    },
  },
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        check = { command = "clippy" },
        cargo = { allFeatures = true },
      },
    },
  },
  clangd = {
    cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=iwyu", "--completion-style=detailed" },
  },
  zls = { settings = { zls = { enable_build_on_save = true } } },
  intelephense = { init_options = { licenceKey = vim.env.INTELEPHENSE_LICENCE } },
  jsonls = {
    -- Load the schema catalog only when the server actually starts
    before_init = function(_, config)
      config.settings.json.schemas = require("schemastore").json.schemas()
    end,
    settings = { json = { validate = { enable = true } } },
  },
  yamlls = {
    before_init = function(_, config)
      config.settings.yaml.schemas = require("schemastore").yaml.schemas()
    end,
    settings = { yaml = { schemaStore = { enable = false, url = "" }, keyOrdering = false } },
  },
  lua_ls = {
    settings = { Lua = { completion = { callSnippet = "Replace" }, hint = { enable = true } } },
  },
  pyright = {
    before_init = function(_, config)
      config.settings = config.settings or {}
      config.settings.python = config.settings.python or {}
      if vim.env.VIRTUAL_ENV then
        config.settings.python.pythonPath = vim.fs.joinpath(vim.env.VIRTUAL_ENV, "bin", "python")
        return
      end
      local root = config.root_dir or vim.uv.cwd() or vim.fn.getcwd()
      local candidates = {
        vim.fs.joinpath(root, ".venv", "bin", "python"),
        vim.fs.joinpath(root, "venv", "bin", "python"),
        vim.fs.joinpath(root, ".env", "bin", "python"),
        vim.fs.joinpath(root, "env", "bin", "python"),
      }
      for _, p in ipairs(candidates) do
        if vim.uv.fs_stat(p) then
          config.settings.python.pythonPath = p
          return
        end
      end
    end,
    settings = {
      python = {
        analysis = {
          autoSearchPaths = true,
          useLibraryCodeForTypes = true,
          diagnosticMode = "openFilesOnly",
          typeCheckingMode = "basic",
        },
      },
    },
  },
  ruff = {
    on_attach = function(client)
      client.server_capabilities.hoverProvider = false
    end,
  },
}

return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate" },
    build = ":MasonUpdate",
    opts = { ui = { border = "rounded" } },
    config = function(_, opts)
      require("mason").setup(opts)

      local registry = require("mason-registry")
      registry.refresh(function()
        for _, name in ipairs(tools) do
          local ok, package = pcall(registry.get_package, name)
          if ok and not package:is_installed() then package:install() end
        end
      end)
    end,
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "saghen/blink.cmp",
      "b0o/SchemaStore.nvim",
    },
    config = function()
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      for name, config in pairs(server_configs) do
        vim.lsp.config(name, config)
      end

      require("mason-lspconfig").setup({ ensure_installed = servers, automatic_enable = { exclude = { "stylua" } } })

      -- System Ruby is too old for mason's ruby-lsp, so only use one already on PATH
      if vim.fn.executable("ruby-lsp") == 1 then vim.lsp.enable("ruby_lsp") end
    end,
  },

  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } } },
  },
}
