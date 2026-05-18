-- Keymaps
-- Global keymaps that aren't plugin-specific

local function toggle_sign_column()
  if vim.wo.signcolumn == "yes" then
    vim.o.signcolumn = "no"
    vim.o.number = false
    vim.o.relativenumber = false
  else
    vim.o.signcolumn = "yes"
    vim.o.number = true
    vim.o.relativenumber = true
  end
end

-- Clear search highlight
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostics
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Terminal
vim.keymap.set('n', '<leader>.', ':10split | term<CR><Esc><Esc>a', { desc = 'Terminal below' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.keymap.set('t', 'jk', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Tabs
vim.keymap.set('n', 'tn', ':tabnew<CR>', { desc = 'New tab' })
vim.keymap.set('n', 'tj', ':tabnext<CR>', { desc = 'Previous tab' })
vim.keymap.set('n', 'tk', ':tabprevious<CR>', { desc = 'Next tab' })
vim.keymap.set('n', 'tc', ':tabclose<CR>', { desc = 'Close tab' })

-- Insert mode escape
vim.keymap.set('i', 'jk', '<Esc>', { desc = 'Use jk in input mode as Esc' })

-- Command mode shortcut
vim.keymap.set('n', ';', ':', { desc = 'Use ; as colon' })

-- Toggle sign column
vim.keymap.set('n', '<leader>l', toggle_sign_column, { desc = 'Toggle sign column' })

-- Buffer management
vim.keymap.set("n", "<Leader>b", ":buffers<CR>:buffer ", { desc = "Select buffer" })
vim.keymap.set("n", "<Leader>a", ":badd ", { desc = "Add buffer" })
vim.keymap.set("n", "<Leader>nn", ":bn<CR>", { desc = "Next buffer" })

-- Window/Tab splitting
vim.keymap.set("n", "<Leader>v", ":vsp ", { desc = "Vertical split" })
vim.keymap.set("n", "<Leader>h", ":sp ", { desc = "Horizontal split" })
vim.keymap.set("n", "<Leader>t", ":tabe ", { desc = "New tab with file" })
vim.keymap.set("n", "<Leader>m", ":tabnew", { desc = "New empty tab" })
