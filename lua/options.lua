-- Force Neovim's terminal clipboard provider. This works in Alacritty without
-- requiring wl-clipboard or xclip to be installed on the host.
vim.g.clipboard = "osc52"

require "nvchad.options"

vim.o.winborder = "rounded"
vim.opt.termguicolors = true
vim.opt.guifont = "JetBrainsMono Nerd Font:h12"
vim.opt.pumheight = 12
vim.opt.number = true
vim.opt.signcolumn = "yes"
