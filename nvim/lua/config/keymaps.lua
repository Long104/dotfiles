vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- options
local opts = function(desc)
  return { desc = desc, noremap = true, silent = true }
end
local keymap = vim.keymap.set
-- normal
keymap("n", "<leader>cm", "<cmd>!cmux markdown open %<cr><cr>", opts "exit insert mode")
keymap("n", "<CR>", "<Esc>", opts "exit insert mode")
keymap({ "i", "t" }, "fj", "<Esc>", opts "exit insert mode")
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>")
keymap("n", "dl", "<cmd>q!<CR>", opts "Close current split")
keymap("n", "r", "<C-r>", opts "Redo")
keymap("n", "e", "<cmd>e!<cr>", opts "Reload")
keymap("n", "<leader>qa", "<cmd>wqa!<cr>", opts "close everything")
keymap("n", "<leader>dm", "<cmd>delm! | delm A-Z0-9<CR>", opts "delete mark")
keymap("n", "<S-l>", "<cmd>e #<CR>", opts "Go to previous tab")
keymap("n", "<leader>ba", "<cmd>%bd|e#|bd#<CR>", opts "Close all tab only the one not")

vim.api.nvim_set_keymap("x", "<leader>ci", 'c/*<C-r>"*/<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>ci", "I/* <Esc>A */<Esc>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("x", "<leader>cr", 'c{/*<C-r>"*/}<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>cr", "I{/* <Esc>A */}<Esc>", { noremap = true, silent = true })

-- diagostic
keymap("n", "Q", function() vim.diagnostic.setloclist() end, opts "Open diagnostic [Q]uickfix list")
-- git

--resize
keymap({ "n", "x" }, "<C-n>k", "<cmd>res +6<cr>", opts "windown horizontally resize +")
keymap({ "n", "x" }, "<C-n>j", "<cmd>res -6<cr>", opts "window horizontally resize -")
keymap({ "n", "x" }, "<C-n>l", "<cmd>vertical resize +6<CR>", opts "window vertical resize +")
keymap({ "n", "x" }, "<C-n>h", "<cmd>vertical resize -6<CR>", opts "window vertical resize -")
keymap({ "n", "x" }, "<C-n>m", "<C-w>=", opts "Make splits equal size")

-- window
keymap("n", "wi", "<C-w>v", opts "Split window vertically")
keymap("n", "wu", "<C-w>s", opts "Split window horizontally")
keymap("n", "wa", "<cmd>only<CR>", opts "Close all tab only the one not")
keymap("n", "wd", "<cmd>close<cr>", opts "close")

-- give permission
keymap("n", "<leader>+x", '<cmd>!chmod +x "%"<CR>', opts "Make file executable")
keymap("n", "<leader>-x", '<cmd>!chmod -x "%"<CR>', opts "Remove executable flag")
keymap("n", "<leader>cp", [[<cmd>let @+ = expand("%")<CR><Left>]], opts "Copy current file path to clipboard")


-- Delete newlines in selected text (join)
vim.keymap.set("v", "<leader>mj", function()
  -- Get the visual selection range
  local start_row = vim.fn.line "v"
  local end_row = vim.fn.line "."
  -- Ensure start_row is less than or equal to end_row
  if start_row > end_row then
    start_row, end_row = end_row, start_row
  end
  -- Loop through each line in the selection
  local current_row = start_row
  while current_row <= end_row do
    local line = vim.api.nvim_buf_get_lines(0, current_row - 1, current_row, false)[1]
    -- vim.notify("Checking line " .. current_row .. ": " .. (line or ""), vim.log.levels.INFO)
    -- If the line is empty, delete it and adjust end_row
    if line == "" then
      vim.cmd(current_row .. "delete")
      end_row = end_row - 1
    else
      current_row = current_row + 1
    end
  end
end, { desc = "[P]Delete newlines in selected text (join)" })

-- open file
vim.keymap.set("n", "<leader>pr", "<cmd>!open -a 'preview' %:p<cr>")
vim.keymap.set("n", "<leader>goi", "oif err != nil {<CR>}<Esc>Oreturn err<cr>")

-- execute lua
vim.keymap.set("n", "<leader><leader>lx", "<cmd>source %<cr>")
vim.keymap.set("n", "<leader>lx", ":.lua<cr>")
vim.keymap.set("v", "<leader>lx", ":lua<cr>")

-- run bun

vim.keymap.set("n", "<leader><leader>jx", "<cmd>!bun %<cr>")

-- java
vim.keymap.set("n", "<leader><leader>jr", "<cmd>!java %<cr>")

-- vitest 
vim.keymap.set("n", "<leader><leader>ta", "<cmd>!npx vitest<cr>")
vim.keymap.set("n", "<leader><leader>to", "<cmd>!npx vitest %<cr>")

-- go
vim.keymap.set("n", "<leader><leader>gx", "<cmd>!go run .<cr>")
vim.keymap.set("n", "<leader><leader>gox", "<cmd>!go run %<cr>")

-- py

vim.keymap.set("n", "<leader><leader>px", "<cmd>!python3 %<cr>")


local function toggle_zoom()
  if vim.t.zoomed then          -- are we currently in a zoom tab?
    vim.cmd('tabclose')         -- yes → close this tab, go back to original layout
    vim.t.zoomed = false        -- clear the flag
  else
    vim.cmd('tab split')        -- no → open current buffer in a NEW full-screen tab
    vim.t.zoomed = true         -- mark this tab as a zoom tab
  end
end

vim.keymap.set('n', '<leader>m', toggle_zoom, { desc = 'Toggle zoom split' })


-- -- Track maximize state per-tab so it toggles correctly
-- local function toggle_maximize()
--   -- If we already maximized (flag set on this tabpage), restore
--   if vim.t.is_maximized then
--     vim.cmd('wincmd =')        -- equalize all splits (<C-w>=)
--     vim.t.is_maximized = false
--   else
--     vim.cmd('wincmd _')        -- max height (<C-w>_)
--     vim.cmd('wincmd |')        -- max width  (<C-w>|)
--     vim.t.is_maximized = true
--   end
-- end
--
-- vim.keymap.set('n', '<leader>m', toggle_maximize, { desc = 'Toggle maximize split' })
