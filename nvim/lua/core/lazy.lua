local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath }
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

require("lazy").setup {
  spec = {
    { import = "plugins" },
    { import = "plugins.ai" },
    { import = "plugins.git" },
    { import = "plugins.lsp" },
    { import = "plugins.mini" },
    { import = "plugins.snack" },
    -- // incomeing feature
    { import = "plugins.note" },

    -- theme
    -- { import = "plugins.theme.github" },
    -- { import = "plugins.theme.kanagawa" },
    { import = "plugins.theme.kanagawa-transparent" },

    -- note
    -- { import = "plugins.note" },
  },
  -- no plugin here needs luarocks; also silences the lua 5.1 health warning
  rocks = { enabled = false },
  checker = {
    notify = false,
    enabled = true,
  },
  change_detect = {
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        -- "matchit",
        -- "matchparen",
        "netrwPlugin",
        "rplugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
        "spellfile",
        -- 'shada',
        "editorconfig",
      },
    },
  },
}
