
return {
  "thesimonho/kanagawa-paper.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("kanagawa-paper").setup({
      undercurl = true,
      transparent = true,       -- <-- transparency (same flag name)
      gutter = false,
      diag_background = false,   -- better with transparency on
      dim_inactive = false,     -- note: snake_case (was dimInactive)
      terminal_colors = true,   -- note: snake_case (was terminalColors)
      cache = false,            -- kanagawa-paper's version of `compile`

      -- Styles moved into a `styles = {}` table with different keys:
      styles = {
        comment = { italic = true },   -- was commentStyle
        functions = { italic = false },-- was functionStyle
        keyword = { italic = true },   -- was keywordStyle
        statement = { bold = true },   -- was statementStyle
        type = { italic = false },     -- was typeStyle
      },

      -- eye-comfort tuning from before (optional)
      color_balance = {
        ink = { brightness = 0.09, saturation = -0.02 },
      },

      overrides = function(colors)
        local theme = colors.theme
        return {
          -- These use literal "none", so they work identically for transparency:
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },
          SignColumn = { fg = "none", bg = "none" },
          WinSeparator = { fg = "#282833", bg = "none" },
          LineNr = { fg = "#808080", bg = "none" },
          WinBar = { fg = "#808080", bg = "none" },

          -- These reference theme colors — field names may differ in
          -- kanagawa-paper. Verify against its palette/theme (see note below).
          LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          TelescopeTitle = { fg = theme.ui.special, bold = true },
          TelescopePromptNormal = { bg = theme.ui.bg_p1 },
          TelescopePromptBorder = { fg = theme.ui.bg_p1, bg = theme.ui.bg_p1 },
          Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
          PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
        }
      end,
    })

    vim.cmd("colorscheme kanagawa-paper-ink")  -- was kanagawa-wave
  end,
}
