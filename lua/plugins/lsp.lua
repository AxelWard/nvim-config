return {
  {
    "neovim/nvim-lspconfig",
  },
  {
    "j-hui/fidget.nvim",
    opts = {},
  },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  {
    "scalameta/nvim-metals",
    dependencies = {
      'nvim-lua/plenary.nvim',
      'hrsh7th/nvim-cmp',
      'hrsh7th/cmp-nvim-lsp',
    },
    ft = { "scala", "sbt", "java" }
  },
}
