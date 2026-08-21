local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("cmp_nvim_lsp").default_capabilities())

vim.lsp.config("*", {
  capabilities = capabilities,
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = true,
        tests = true,
      },
      completion = {
        postfix = {
          enable = false,
        },
      },
      server = {
        extraEnv = {},
      },
      check = {
        allTargets = true,
      },
    },
  },
})
vim.lsp.enable("rust_analyzer")

vim.lsp.enable("vimls")

vim.lsp.config("pylsp", {
  settings = {
    pylsp = {
      plugins = {
        pylsp_mypy = {
          enabled = true,
          live_mode = false,
          report_progress = false,
          strict = false,
        },

        rope_autoimport = { enabled = true },
        rope_completion = { enabled = true },

        flake8 = {
          enabled = true,
          maxLineLength = 120,
        },

        pyls_isort = { enabled = true },

        pylsp_black = {
          enabled = true,
          line_length = 120,
        },

        jedi_completion = { enabled = true, fuzzy = true },
        jedi_hover = { enabled = true },
        jedi_references = { enabled = true },

        pycodestyle = { enabled = false },
        yapf = { enabled = false },
        autopep8 = { enabled = false },
      },
    },
  },
})
vim.lsp.enable("pylsp")

vim.lsp.enable("elixirls")

vim.lsp.enable("eslint")

vim.lsp.enable("ts_ls")

vim.lsp.enable("terraformls")

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          "~/.local/share/nvim/lazy/plenary.nvim/lua",
        },
      },
    },
  },
})
vim.lsp.enable("lua_ls")

vim.lsp.enable("solidity_ls_nomicfoundation")

vim.lsp.config.emmet_language_server = {
  cmd = { "emmet-language-server", "--stdio" },
  filetypes = {
    "css",
    "eruby",
    "html",
    "javascript",
    "javascriptreact",
    "less",
    "sass",
    "scss",
    "pug",
    "typescriptreact",
  },
  root_markers = { ".git" },
  init_options = {
    --- @type string[]
    excludeLanguages = {},
    --- @type string[]
    extensionsPath = {},
    --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/preferences/)
    preferences = {},
    --- @type boolean Defaults to `true`
    showAbbreviationSuggestions = true,
    --- @type "always" | "never" Defaults to `"always"`
    showExpandedAbbreviation = "always",
    --- @type boolean Defaults to `false`
    showSuggestionsAsSnippets = false,
    --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/syntax-profiles/)
    syntaxProfiles = {},
    --- @type table<string, string> [Emmet Docs](https://docs.emmet.io/customization/snippets/#variables)
    variables = {},
  },
}
vim.lsp.enable("emmet_language_server")

vim.lsp.enable("jdtls")

vim.lsp.config("gopls", {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
      gofumpt = true,
    },
  },
})
vim.lsp.enable("gopls")

vim.lsp.enable("bashls")

vim.lsp.enable("circom-lsp")

vim.lsp.enable("clangd")
