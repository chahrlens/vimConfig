
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ts_ls  = {},   -- para Node / TypeScript
        dartls = {},   -- para Dart / Flutter (asegúrate de tener Flutter SDK)
      },
    },
  },
}
