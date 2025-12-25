-- Highly experimental plugin that completely replaces the UI for messages, cmdline and the popupmenu
-- https://github.com/folke/noice.nvim

vim.pack.add {
  'https://github.com/folke/noice.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
  -- OPTIONAL:
  --   `nvim-notify` is only needed, if you want to use the notification view.
  --   If not available, we use `mini` as the fallback
  -- 'https://github.com/rcarriga/nvim-notify',
}

require('noice').setup {
  lsp = {
    progress = { enabled = false },
    -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
    override = {
      ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
      ['vim.lsp.util.stylize_markdown'] = true,
      -- ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
    },
    hover = { enabled = true },
    signature = { enabled = true },
  },
  -- you can enable a preset for easier configuration
  presets = {
    bottom_search = true, -- use a classic bottom cmdline for search
    command_palette = true, -- position the cmdline and popupmenu together
    long_message_to_split = true, -- long messages will be sent to a split
    inc_rename = false, -- enables an input dialog for inc-rename.nvim
    lsp_doc_border = true, -- add a border to hover docs and signature help
  },
}

-- lsp hover doc scrolling
vim.keymap.set({ 'n', 'i', 's' }, '<C-f>', function()
  if not require('noice.lsp').scroll(10) then return '<C-f>' end
end, { silent = true, expr = true })

vim.keymap.set({ 'n', 'i', 's' }, '<C-b>', function()
  if not require('noice.lsp').scroll(-10) then return '<C-b>' end
end, { silent = true, expr = true })
