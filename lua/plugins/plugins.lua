return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ':TSUpdate'
  },
  {
    "nvim-telescope/telescope.nvim", version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    }
  },
  {
    'sindrets/diffview.nvim',
    config = function()
      require("diffview").setup({
        use_icons = false
      })
    end
  },
  { "f-person/git-blame.nvim" },
  { "norcalli/nvim-colorizer.lua" }
}
