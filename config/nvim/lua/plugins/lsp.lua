-- Native LSP support. Server defaults are provided by nvim-lspconfig's
-- runtime `lsp/*.lua` files and enabled through Neovim's builtin API.
vim.pack.add({
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/mason-org/mason-lspconfig.nvim',
})

require('mason').setup()
require('mason-lspconfig').setup({
  ensure_installed = { 'expert' },
  automatic_enable = false,
})

vim.diagnostic.config({
  severity_sort = true,
  virtual_text = {
    spacing = 2,
    source = 'if_many',
  },
  float = {
    border = 'rounded',
    source = true,
  },
})

vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

local landfolk_repo = vim.fn.expand('~/code/landfolk')
local landfolk_api = landfolk_repo .. '/apps/api'

-- Index the checkout that owns the API file. Keep the main checkout as a fallback for other Ruby files.
local function ruby_root(bufnr, on_dir)
  local repo = vim.fs.root(bufnr, 'flake.nix')
  if repo then
    local api = repo .. '/apps/api'
    local file = vim.api.nvim_buf_get_name(bufnr)
    if vim.startswith(file, api .. '/') and vim.fn.filereadable(api .. '/Gemfile') == 1 then
      on_dir(api)
      return
    end
  end

  if vim.fn.filereadable(landfolk_repo .. '/flake.nix') == 1 and vim.fn.filereadable(landfolk_api .. '/Gemfile') == 1 then
    on_dir(landfolk_api)
  end
end

local function ruby_command(command)
  return function(dispatchers, config)
    local repo = vim.fs.dirname(vim.fs.dirname(config.root_dir))
    return vim.lsp.rpc.start(
      { 'nix', 'develop', repo .. '#api', '-c', 'bash', '-c', command },
      dispatchers,
      { cwd = config.root_dir }
    )
  end
end

vim.lsp.config('ruby_lsp', {
  cmd = ruby_command([[
    set -e
    mkdir -p .ruby-lsp
    if [ ! -f .ruby-lsp/Gemfile ]; then
      printf '%s\n' \
        'eval_gemfile(File.expand_path("../Gemfile", __dir__))' \
        'gem "ruby-lsp", require: false, group: :development' \
        'gem "ruby-lsp-rails", require: false, group: :development' \
        'gem "debug", require: false, group: :development' > .ruby-lsp/Gemfile
    fi
    if [ ! -f .ruby-lsp/.gitignore ]; then
      printf '*\n' > .ruby-lsp/.gitignore
    fi
    export BUNDLE_GEMFILE=.ruby-lsp/Gemfile
    (bundle check || bundle install) >&2
    exec bundle exec ruby-lsp
  ]]),
  root_dir = ruby_root,
})

vim.lsp.config('sorbet', {
  cmd = ruby_command('bundle exec srb tc --lsp --disable-watchman'),
  root_dir = ruby_root,
})

local function definition_in_tab()
  -- Use a custom list handler so the tab is only created after LSP returns
  -- at least one definition location.
  vim.lsp.buf.definition({
    on_list = function(options)
      -- Reuse Neovim's quickfix navigation for the returned LSP locations.
      vim.fn.setqflist({}, ' ', options)
      vim.cmd.tabnew()
      vim.cmd.cfirst()

      -- If there are several possible definitions, leave the list visible so
      -- the other locations are easy to inspect.
      if #options.items > 1 then
        vim.cmd('botright copen')
      end
    end,
  })
end

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-keymaps', { clear = true }),
  callback = function(event)
    local opts = { buffer = event.buf }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, vim.tbl_extend('force', opts, { desc = 'Go to definition' }))
    vim.keymap.set('n', '<leader>gd', definition_in_tab, vim.tbl_extend('force', opts, { desc = 'Go to definition in tab' }))
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, vim.tbl_extend('force', opts, { desc = 'Go to declaration' }))
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, vim.tbl_extend('force', opts, { desc = 'Go to implementation' }))
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, vim.tbl_extend('force', opts, { desc = 'Find references' }))
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, vim.tbl_extend('force', opts, { desc = 'Show documentation' }))
    vim.keymap.set('n', '<leader>lk', vim.lsp.buf.signature_help, vim.tbl_extend('force', opts, { desc = 'Show signature help' }))
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, vim.tbl_extend('force', opts, { desc = 'Rename symbol' }))
    vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, vim.tbl_extend('force', opts, { desc = 'Code action' }))
    vim.keymap.set('n', '<leader>lf', function()
      vim.lsp.buf.format({ async = true })
    end, vim.tbl_extend('force', opts, { desc = 'Format buffer' }))

    vim.keymap.set('n', '[d', function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, vim.tbl_extend('force', opts, { desc = 'Previous diagnostic' }))
    vim.keymap.set('n', ']d', function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, vim.tbl_extend('force', opts, { desc = 'Next diagnostic' }))
    vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, vim.tbl_extend('force', opts, { desc = 'Line diagnostics' }))

    if vim.lsp.inlay_hint and vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }) ~= nil then
      vim.keymap.set('n', '<leader>lh', function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }), { bufnr = event.buf })
      end, vim.tbl_extend('force', opts, { desc = 'Toggle inlay hints' }))
    end
  end,
})

vim.lsp.enable({ 'expert', 'ruby_lsp', 'sorbet', 'gdscript' })
require('core.lsp-idle').setup()
