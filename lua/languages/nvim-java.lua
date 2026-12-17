return {
  'nvim-java/nvim-java',
  config = function()
    require('java').setup()
    vim.lsp.config('jdtls', {
      settings = {
        java = {
          configuration = {
            maven = {
              userSettings = vim.fn.expand '~/.m2/settings.xml',
            },
          },
        },
      },
    })
    vim.lsp.enable 'jdtls'
  end,
}
