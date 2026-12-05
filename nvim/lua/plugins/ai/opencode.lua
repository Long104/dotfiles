-- OpenCode v2 dropped `--port`; the TUI registers a background service that
-- opencode.nvim discovers via ~/.local/state/opencode/service.json.
local opencode_term_cmd = "opencode"

-- snacks.terminal caches terminals by cmd/cwd/env/count only (win opts are
-- ignored after creation), so re-apply the geometry on every toggle.
---@param win_opts snacks.win.Config
local function opencode_toggle(win_opts)
  local term, created = require("snacks.terminal").get(opencode_term_cmd, { win = win_opts })
  if created then
    return term
  end
  local visible = term:win_valid()
  local was_position = term.opts.position
  -- a right split is sized from opts.width (win.lua open_win), so always
  -- overwrite it — otherwise the float's 0.8 leaks into the sidebar size
  term.opts.width = win_opts.width
  for k, v in pairs(win_opts) do
    term.opts[k] = v
  end
  if not visible then
    return term:show()
  end
  if was_position == win_opts.position then
    return term:hide() -- already open in this layout -> toggle off
  end
  term:hide()
  return term:show() -- open in the other layout
end

return {
  "NickvanDyke/opencode.nvim",
  dependencies = {
    -- Recommended for `ask()` and `select()`.
    -- Required for `snacks` provider.
    ---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
  },
  keys = {
    {
      mode = { "n", "x" },
      "aia",
      function()
        require("opencode").ask("@this: ")
      end,
      desc = "Ask opencode",
    },
    {
      mode = { "n", "x" },
      "aip",
      function()
        require("opencode").ask("@grapple: ")
      end,
      desc = "Ask opencode",
    },
    {
      mode = { "n", "x" },
      "aib",
      function()
        require("opencode").ask("@")
      end,
      desc = "Ask opencode",
    },
    {
      mode = { "n", "x" },
      "aie",
      function()
        require("opencode").select()
      end,
      desc = "Execute opencode action…",
    },
    {
      mode = { "n", "x" },
      "air",
      function()
        return require("opencode").operator("@this: ...")
      end,
      expr = true,
      desc = "Add range to opencode and ask",
    },
    {
      mode = { "n" },
      "ail",
      function()
        return require("opencode").operator("@this: ...") .. "_"
      end,
      expr = true,
      desc = "Add line to opencode and ask",
    },
    {
      mode = { "n", "t" },
      "ait",
      function()
        opencode_toggle { position = "float", enter = true, width = 0.9, height = 0.9, border = "rounded" }
      end,
      desc = "Toggle opencode (float)",
    },
    {
      mode = { "n", "t" },
      "ais",
      function()
        opencode_toggle { position = "right", enter = true, width = 0.4 }
      end,
      desc = "Toggle opencode (sidebar)",
    },
    {
      mode = { "n", "t" },
      "ai2",
      function()
        require("snacks.terminal").toggle("OPENCODE_CONFIG_CONTENT='{\"mcp\":{}}' opencode", {
          win = { position = "right", enter = false },
        })
      end,
      desc = "Toggle opencode",
    },
    {
      mode = { "n", "t" },
      "ai1",
      function()
        require("snacks.terminal").toggle(
          table.concat({
            "OPENCODE_CONFIG_CONTENT='{\"mcp\":{}}'",
            "OPENCODE_DISABLE_DEFAULT_PLUGINS=true",
            "OPENCODE_DISABLE_CLAUDE_CODE=true",
            "opencode",
          }, " "),
          { win = { position = "right", enter = false } }
        )
      end,
      desc = "Toggle opencode",
    },
    {
      mode = { "n" },
      "aihu",
      function()
        require("opencode").command "session.half.page.up"
      end,
      desc = "opencode half page up",
    },
    {
      mode = { "n" },
      "aihd",
      function()
        require("opencode").command "session.half.page.down"
      end,
      desc = "opencode half page down",
    },
    -- You may want these if you stick with the opinionated "<C-a>" and "<C-x>" above — otherwise consider "<leader>o".
    -- { mode = { "n" }, "+", "<C-a>", desc = "Increment", noremap = true },
    -- { mode = { "n" }, "-", "<C-x>", desc = "Decrement", noremap = true },
  },
  config = function()
    ---@type snacks.terminal.Opts
    local snacks_terminal_opts = {
      win = {
        position = "float",
        enter = false,
        width = 0.9,
        height = 0.9,
        border = "rounded",
      },
    }

    ---@type opencode.Opts
    vim.g.opencode_opts = {
      server = {
        -- Only runs when no running server is discovered; starts the TUI.
        start = function()
          require("snacks.terminal").open(opencode_term_cmd, snacks_terminal_opts)
        end,
      },
      select = {
        prompts = {
          diagnostics = "Explain @diagnostics",
          diff = "Review the following git diff for correctness and readability: @diff",
          document = "Add comments documenting @this",
          explain = "Explain @this and its context",
          fix = "Fix @diagnostics",
          implement = "Implement @this",
          optimize = "Optimize @this for performance and readability",
          review = "Review @this for correctness and readability",
          test = "Add tests for @this",
          grapple_review = table.concat({
            "You are an AI assistant helping me work across my current working set.",
            "",
            "Here are the files I've tagged with grapple (`@grapple`).",
            "Review them together, summarize their purpose, and suggest improvements.",
            "",
            "@grapple",
          }, "\n"),
        },
      },
      ask = {
        prompt = "Ask opencode: ",
        blink_cmp_sources = { "opencode", "buffer" },
        snacks = {
          icon = "󰚩 ",
          win = {
            title_pos = "left",
            relative = "cursor",
            row = -3, -- Row above the cursor
            col = 0, -- Align with the cursor
          },
        },
      },
    }

    -- Required for `opts.events.reload`.
    vim.o.autoread = true
  end,
}

-- Name	Prompt
-- diagnostics	Explain @diagnostics
-- diff	Review the following git diff for correctness and readability: @diff
-- document	Add comments documenting @this
-- explain	Explain @this and its context
-- fix	Fix @diagnostics
-- implement	Implement @this
-- optimize	Optimize @this for performance and readability
-- review	Review @this for correctness and readability
-- t=31337;OKest	Add tests for @this
