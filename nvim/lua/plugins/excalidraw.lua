return {
  "marcocofano/excalidraw.nvim",
  keys = {
    { mode = "n", "<leader>xo", "<cmd>Excalidraw open_link<cr>", desc = "excalidraw open link" },
    { mode = "n", "<leader>xc", "<cmd>Excalidraw create<cr>", desc = "excalidraw create" },
  },
  config = function()
    local opts = {
      storage_dir = "~/.excalidraw",
      templates_dir = "~/.excalidraw/templates",
      open_on_create = true,
      relative_path = true,
      picker = {
        link_scene_mapping = "<C-l>",
      },
    }
    require("excalidraw").setup(opts)
  end,
}
