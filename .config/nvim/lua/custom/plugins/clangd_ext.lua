return {
  {
    'dchinmay2/clangd_extensions.nvim',
    config = function()
      local extensions = require 'clangd_extensions'
      vim.keymap.set('n', '<leader>a', '<cmd>ClangdSwitchSourceHeader<CR>')
    end,
  },
}
