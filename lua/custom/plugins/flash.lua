-- Navigate your code with search labels, enhanced character motions and Treesitter integration
-- https://github.com/folke/flash.nvim

vim.pack.add { 'https://github.com/folke/flash.nvim' }

require('flash').setup {
  search = {
    incremental = true,
  },
  jump = {
    autojump = true,
  },
}

vim.keymap.set('n', '<leader>tf', function() require('flash').toggle() end, { desc = '[T]oggle [F]lash' })
