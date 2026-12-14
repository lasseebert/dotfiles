-- Disable the spacebar key's default behavior in Normal and Visual modes
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- delete single character without copying into register
vim.keymap.set('n', 'x', '"_x')

vim.keymap.set('n', '<C-q>', function()
  local namespace = vim.api.nvim_create_namespace('nvim.multicursor')
  if #vim.api.nvim_buf_get_extmarks(0, namespace, 0, -1, { limit = 1 }) == 0 then
    vim.cmd.normal({ args = { vim.keycode('<C-q>') }, bang = true })
  else
    vim.api.nvim_buf_clear_namespace(0, namespace, 0, -1)
  end
end, { desc = 'Clear multicursors or enter Visual Block mode' })

-- Vertical scroll and center
vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')

-- Find and center
vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

-- Tabs
vim.keymap.set('n', '<leader>to', ':tabnew<CR>', { desc = 'Open new tab' })
vim.keymap.set('n', '<leader>tx', ':tabclose<CR>', { desc = 'Close current tab' })
vim.keymap.set('n', '<leader>tc', ':tabonly<CR>', { desc = 'Close all other tabs' })
vim.keymap.set('n', '<Tab>', ':tabn<CR>', { desc = 'Go to next tab' })
vim.keymap.set('n', '<S-Tab>', ':tabp<CR>', { desc = 'Go to previous tab' })
vim.keymap.set("n", "<leader>th", ":tabmove -1<CR>", { desc = 'Move current tab to the left' })
vim.keymap.set("n", "<leader>tl", ":tabmove +1<CR>", { desc = 'Move current tab to the right' })

-- Stay in indent mode
vim.keymap.set('v', '<', '<gv')
vim.keymap.set('v', '>', '>gv')

-- Keep last yanked when pasting
vim.keymap.set('v', 'p', '"_dP')

-- Fast escape from insert mode
vim.keymap.set("i", "kj", "<Esc>")

-- Do not map Y to y$
vim.keymap.set("n", "Y", "Y")

-- Hide incsearch highlight
vim.keymap.set("n", "//", ":nohlsearch<CR>")

-- Search with "very magic" mode
vim.keymap.set("n", "/", "/\\v")
vim.keymap.set("v", "/", "/\\v")
vim.keymap.set("c", "%s/", "%smagic/")
vim.keymap.set("c", "\\>s/", "\\>smagic/")
vim.keymap.set("n", ":g/", ":g/\\v")
vim.keymap.set("n", ":g//", ":g//\\v")

-- Open file in Chrome
vim.keymap.set('n', '<Leader>oc', ':silent !google-chrome %<CR>:redraw!<CR>', { desc = 'Open current file in Chrome' })

-- Open scratchpad files
vim.keymap.set('n', '<Leader>or', ':e ~/tmp/scratchpad.rb<CR>', { desc = 'Open Ruby scratchpad' })
vim.keymap.set('n', '<Leader>oe', ':e ~/tmp/scratchpad.ex<CR>', { desc = 'Open Elixir scratchpad' })
vim.keymap.set('n', '<Leader>ot', ':e ~/tmp/todo.md<CR>', { desc = 'Open Todo scratchpad' })
vim.keymap.set('n', '<Leader>on', ':e ~/tmp/notes.md<CR>', { desc = 'Open Notes scratchpad' })

-- Copy current relative file path to clipboard
vim.keymap.set('n', '<Leader>cp', ':let @+ = expand("%")<CR>:echo "Copied file path: " . @+<CR>', { desc = 'Copy current file path to clipboard' })

-- Restart Neovim while preserving the current session
vim.keymap.set('n', '<leader>r', function()
  local session = vim.fn.stdpath('state') .. '/restart_session.vim'
  vim.cmd('mksession! ' .. vim.fn.fnameescape(session))
  vim.cmd('restart source ' .. vim.fn.fnameescape(session))
end, { desc = 'Restart Neovim' })
