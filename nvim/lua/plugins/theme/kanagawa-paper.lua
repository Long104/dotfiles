return {
  -- 1. Install the theme
  {
    "thesimonho/kanagawa-paper.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      undercurl = true,
      transparent = false,
      dim_inactive = false,
      terminal_colors = true,

      styles = {
        comment = { italic = true },
        functions = { italic = false },
        keyword = { italic = false, bold = false },
        statement = { italic = false, bold = false },
        type = { italic = false },
      },

      -- Eye-comfort tuning: keep the muted feel, nudge brightness up
      -- just enough so text stays crisp (not washed-out / "sleepy").
      -- color_balance = {
      --   ink = { brightness = 0.08, saturation = -0.03 },
      --   canvas = { brightness = 0, saturation = 0 },
      -- },
      color_balance = {
        ink = { brightness = 0.09, saturation = -0.02 },
        canvas = { brightness = 0, saturation = 0 },
      },
    },
  },

  -- 2. Tell LazyVim to use it
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa-paper-ink", -- dark. use "kanagawa-paper" for auto light/dark
    },
  },
}
