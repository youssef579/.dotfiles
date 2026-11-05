return {
  {
    'norcalli/nvim-colorizer.lua',
    config = function()
      require('colorizer').setup {
        'html',
        'css',
        'sass',
        'json',
        'javascript',
        'typescript',
        'javascriptreact',
        'typescriptreact',
      }
    end,
  },
}
