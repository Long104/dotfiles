return {
  {
    "mrjones2014/smart-splits.nvim",
    opts = {
      at_edge = "stop",
      float_win_behavior = "previous",
      multiplexer_integration = "tmux",
      move_cursor_same_row = false,
    },
    keys = {
      -- moving between splits (smart-splits' own float_win_behavior
      -- handles floating windows, so no relative ~= "" guard here --
      -- that guard is what trapped <C-l> inside floats/input windows)
      { mode = { "n", "v", "x" }, "<c-h>", function()
        require("smart-splits").move_cursor_left()
      end, desc = "Move left" },
      { mode = { "n", "v", "x" }, "<c-j>", function()
        require("smart-splits").move_cursor_down()
      end, desc = "Move down" },
      { mode = { "n", "v", "x" }, "<c-k>", function()
        require("smart-splits").move_cursor_up()
      end, desc = "Move up" },

      { mode = { "n", "v", "x" }, "<c-l>", function()
        require("smart-splits").move_cursor_right()
      end, desc = "Move right" },
      { mode = { "n", "v", "x" }, "<c-\\>", function()
        require("smart-splits").move_cursor_previous()
      end, desc = "Move previous" },
      -- insert mode: only <C-l> (NOT <C-h> -- that's backspace while typing).
      -- exits insert, then moves right, so it works from the explorer
      -- filter box too.
      { mode = "i", "<c-l>", function()
        vim.cmd("stopinsert")
        require("smart-splits").move_cursor_right()
      end, desc = "Move right" },
      -- resizing splits (accepts count, e.g. `10<A-h>`)
      { "<A-h>", function() require("smart-splits").resize_left() end, desc = "Resize left" },
      { "<A-j>", function() require("smart-splits").resize_down() end, desc = "Resize down" },
      { "<A-k>", function() require("smart-splits").resize_up() end, desc = "Resize up" },
      { "<A-l>", function() require("smart-splits").resize_right() end, desc = "Resize right" },
    },
  },
}
