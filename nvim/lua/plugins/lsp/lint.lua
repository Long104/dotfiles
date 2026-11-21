return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufWritePost", "BufNewFile" },
  config = function()
    local lint = require "lint"

    -- Uses nvim-lint's built-in linter definitions (cmd/args/parser).
    -- Don't assign `lint.linters = {...}`: that wipes every built-in.
    -- JS/TS (oxlint, biome) and Python (ruff) already run as LSP servers
    -- (mason-lspconfig auto-enables them), so they aren't listed here.
    lint.linters_by_ft = {
      go = { "golangcilint" },
      dockerfile = { "hadolint" },
    }

    local function try_linting()
      -- ignore_errors: stay quiet when a linter isn't installed (e.g. hadolint)
      lint.try_lint(nil, { ignore_errors = true })
    end

    vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("lint", { clear = true }),
      callback = try_linting,
    })

    vim.keymap.set("n", "<leader>l", try_linting, { desc = "Trigger linting for current file" })
  end,
}
