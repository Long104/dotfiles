return {
  {
    "williamboman/mason-lspconfig.nvim",
    -- load (and pull in vim.lsp) only when a real file is opened
    event = { "BufReadPre", "BufNewFile" },
    -- config, not init: init runs at startup and would load vim.lsp early
    config = function(_, opts)
      -- EMFILE fix (macOS): 14+ LSP servers × recursive didChangeWatchedFiles watchers exhausted the fd limit; Neovim 0.11+ honors this opt-out and falls back to its own change detection.
      vim.lsp.config("*", {
        capabilities = {
          workspace = {
            didChangeWatchedFiles = { dynamicRegistration = false },
          },
          -- one encoding for every server (utf-16 is the one the LSP spec
          -- requires all servers to support). Without this ruff picks utf-8
          -- next to pyright's utf-16 and multi-client actions warn.
          general = { positionEncodings = { "utf-16" } },
        },
      })
      -- grammar checker: prose only, not comments in code files
      vim.lsp.config("harper_ls", { filetypes = { "markdown", "text", "gitcommit" } })
      -- by default graphql also attaches to every js/ts file
      vim.lsp.config("graphql", { filetypes = { "graphql" } })
      -- gotmpl isn't a filetype Neovim detects; drop it to silence checkhealth
      vim.lsp.config("gopls", { filetypes = { "go", "gomod", "gowork" } })
      -- lspconfig's default list has ~20 filetypes Neovim doesn't know
      -- (ejs, hbs, mdx, ...), which only produce checkhealth warnings
      vim.lsp.config("tailwindcss", {
        filetypes = {
          "html", "css", "scss", "sass", "less",
          "javascript", "javascriptreact", "typescript", "typescriptreact",
          "vue", "svelte", "astro",
        },
      })
      require("mason-lspconfig").setup(opts)
    end,
    opts = {
      -- stylua is installed for conform (format.lua); its LSP mode would be a
      -- second, redundant lua formatter process
      automatic_enable = { exclude = { "stylua" } },
      -- list of servers for mason to install
      ensure_installed = {
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "lua_ls",
        "graphql",
        "prismals",
        "pyright",
        "biome",
        "gopls",
        "harper_ls",
        "terraformls",
        "jsonls",
        "oxlint"
      },
    },
    dependencies = {
      {
        "williamboman/mason.nvim",
        opts = {
          ui = {
            icons = {
              package_installed = "✓",
              package_pending = "➜",
              package_uninstalled = "✗",
            },
          },
        },
      },
      "neovim/nvim-lspconfig",
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- not VeryLazy: it requires mason-lspconfig, which would load vim.lsp
    -- right after the dashboard
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      ensure_installed = {
        "prettier", -- prettier formatter
        "stylua",   -- lua formatter
        "golangci-lint",
        "ruff",
      },
    },
    dependencies = {
      "williamboman/mason.nvim",
    },
  },
}
