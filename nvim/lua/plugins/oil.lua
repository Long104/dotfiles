return {
  "stevearc/oil.nvim",
  ---@module 'oil'
  ---@type oil.SetupOpts
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- Lazy-loaded on the keys below, or when a directory buffer is opened
  -- (`nvim .`, `:e src/`) via the autocmd in init.
  init = function()
    -- keep netrw from claiming directory buffers before oil loads
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
    local group = vim.api.nvim_create_augroup("oil_lazy_dir", { clear = true })
    vim.api.nvim_create_autocmd("BufEnter", {
      group = group,
      callback = function(ev)
        local name = vim.api.nvim_buf_get_name(ev.buf)
        if name ~= "" and vim.fn.isdirectory(name) == 1 then
          vim.api.nvim_del_augroup_by_id(group)
          require("lazy").load { plugins = { "oil.nvim" } }
          -- at startup (`nvim .`) oil renames the buffer to oil:// but the
          -- read already happened, so re-read it to let oil render it
          vim.schedule(function()
            if vim.api.nvim_buf_is_valid(ev.buf) and vim.bo[ev.buf].filetype ~= "oil" then
              vim.api.nvim_buf_call(ev.buf, function() vim.cmd.edit() end)
            end
          end)
        end
      end,
    })
  end,
  keys = {
    {
      "<leader>o",
      function()
        require("oil").toggle_float()
      end,
      mode = "n",
      desc = "Toggle oil (floating)",
    },
    { "-", "<CMD>Oil<CR>", mode = "n", desc = "Open parent directory" },
  },
  opts = {
    -- Oil takes over directory buffers (e.g. `nvim .` or `:e src/`)
    default_file_explorer = true,
    columns = {
      "icon",
      -- "permissions",
      -- "size",
      -- "mtime",
    },
    buf_options = {
      buflisted = false,
      bufhidden = "hide",
    },
    win_options = {
      wrap = false,
      signcolumn = "no",
      cursorcolumn = false,
      foldcolumn = "0",
      spell = false,
      list = false,
      conceallevel = 3,
      concealcursor = "nvic",
    },
    -- Send deleted files to the trash instead of permanently deleting them
    delete_to_trash = true,
    skip_confirm_for_simple_edits = false,
    prompt_save_on_select_new_entry = true,
    cleanup_delay_ms = 2000,
    lsp_file_methods = {
      enabled = true,
      timeout_ms = 1000,
      autosave_changes = false,
    },
    constrain_cursor = "editable",
    watch_for_changes = false,
    use_default_keymaps = true,
    keymaps = {
      ["g?"] = { "actions.show_help", mode = "n" },
      ["<CR>"] = "actions.select",
      ["<C-s>"] = { "actions.select", opts = { vertical = true } },
      ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
      ["<C-t>"] = { "actions.select", opts = { tab = true } },
      ["<C-p>"] = "actions.preview",
      ["<C-c>"] = { "actions.close", mode = "n" },
      ["<C-l>"] = "actions.refresh",
      ["-"] = { "actions.parent", mode = "n" },
      ["_"] = { "actions.open_cwd", mode = "n" },
      ["`"] = { "actions.cd", mode = "n" },
      ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
      ["gs"] = { "actions.change_sort", mode = "n" },
      ["gx"] = "actions.open_external",
      ["g."] = { "actions.toggle_hidden", mode = "n" },
      ["g\\"] = { "actions.toggle_trash", mode = "n" },
    },
    view_options = {
      show_hidden = false,
      is_hidden_file = function(name, bufnr)
        local m = name:match "^%."
        return m ~= nil
      end,
      is_always_hidden = function(name, bufnr)
        return false
      end,
      natural_order = "fast",
      case_insensitive = false,
      sort = {
        { "type", "asc" },
        { "name", "asc" },
      },
    },
    -- Centered floating window (used by `:Oil --float`)
    float = {
      padding = 2,
      max_width = 0.6,
      max_height = 0.6,
      border = "rounded",
      win_options = {
        winblend = 0,
      },
      preview_split = "auto",
      override = function(conf)
        return conf
      end,
    },
    preview_win = {
      update_on_cursor_moved = true,
      preview_method = "fast_scratch",
      disable_preview = function(filename)
        return false
      end,
      win_options = {},
    },
    confirmation = {
      max_width = 0.9,
      min_width = { 40, 0.4 },
      width = nil,
      max_height = 0.9,
      min_height = { 5, 0.1 },
      height = nil,
      border = "rounded",
      win_options = {
        winblend = 0,
      },
    },
    progress = {
      max_width = 0.9,
      min_width = { 40, 0.4 },
      width = nil,
      max_height = { 10, 0.9 },
      min_height = { 5, 0.1 },
      height = nil,
      border = "rounded",
      minimized_border = "none",
      win_options = {
        winblend = 0,
      },
    },
  },
}
