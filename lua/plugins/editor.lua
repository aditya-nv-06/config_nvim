return {
  { "stevearc/conform.nvim", event = { "BufReadPre", "BufNewFile" }, opts = require("configs.conform") },
  { "rmagatti/auto-session", lazy = false, opts = { suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" } } },
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("configs.treesitter")
    end,
  },
  { "tpope/vim-fugitive", cmd = { "Git", "G" } },
  { "numToStr/Comment.nvim", event = "VeryLazy", config = true },
  { "NvChad/nvim-colorizer.lua", event = { "BufReadPost", "BufNewFile" }, config = true },
  { "windwp/nvim-autopairs", event = "InsertEnter", config = true },
}
