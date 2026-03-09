-- A collection of QoL plugins for Neovim
-- https://github.com/folke/snacks.nvim

vim.pack.add { 'https://github.com/folke/snacks.nvim' }

require('snacks').setup {
  bigfile = { enabled = true },
  dashboard = { enabled = false },
  explorer = { enabled = false },
  indent = { enabled = false },
  input = { enabled = true },
  picker = { enabled = false },
  notifier = { enabled = false },
  quickfile = { enabled = true },
  scope = { enabled = false },
  scroll = { enabled = false },
  statuscolumn = { enabled = true },
  terminal = { enabled = true },
  words = { enabled = false },
}

vim.keymap.set('n', '<leader>tt', function() require('snacks').terminal() end, { desc = '[T]oggle [T]erminal' })
