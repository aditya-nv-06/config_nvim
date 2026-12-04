-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "carbonfox",
	hl_override = {
		Normal = { fg = "#c0caf5", bg = "#1a1b26" },
		NormalFloat = { fg = "#c0caf5", bg = "#1f2335" },
		FloatBorder = { fg = "#7aa2f7", bg = "#1f2335" },
		Pmenu = { fg = "#c0caf5", bg = "#1f2335" },
		PmenuSel = { fg = "#1a1b26", bg = "#7aa2f7", bold = true },
		PmenuBorder = { fg = "#414868", bg = "#1f2335" },
		CmpItemAbbrMatch = { fg = "#7dcfff", bold = true },
		CmpItemAbbrMatchFuzzy = { fg = "#7dcfff", bold = true },
		CmpItemKind = { fg = "#bb9af7" },
		CmpItemMenu = { fg = "#565f89", italic = true },
		DiagnosticVirtualTextError = { fg = "#f7768e", bg = "#292e42" },
		DiagnosticVirtualTextWarn = { fg = "#e0af68", bg = "#292e42" },
		TelescopeBorder = { fg = "#414868", bg = "#1a1b26" },
		TelescopePromptBorder = { fg = "#7aa2f7", bg = "#1f2335" },
		TelescopePromptTitle = { fg = "#1a1b26", bg = "#7aa2f7", bold = true },
		TelescopeResultsTitle = { fg = "#7dcfff", bg = "#1a1b26", bold = true },
		TelescopePreviewTitle = { fg = "#9ece6a", bg = "#1a1b26", bold = true },
		TelescopeSelection = { fg = "#c0caf5", bg = "#292e42", bold = true },
		TelescopeMatching = { fg = "#7dcfff", bold = true },
	},
}

M.nvdash = { load_on_startup = true }
M.ui = {
  nvdash = {
    load_on_startup = true,
    header = {
      "  _   _       _   _           _     ",
      " | \\ | |     | | (_)         | |    ",
      " |  \\| |_   _| |_ _  ___  ___| |__  ",
      " | . ` | | | | __| |/ _ \\/ __| '_ \\ ",
      " | |\\  | |_| | |_| |  __/ (__| | | |",
      " |_| \\_|\\__,_|\\__|_|\\___|\\___|_| |_|",
    },
    buttons = {
      { "e", "New file", "<cmd>ene!<CR>" },
      { "f", "Find file", "<cmd>Telescope find_files<CR>" },
      { "r", "Recent files", "<cmd>Telescope oldfiles<CR>" },
      { "s", "Settings", "<cmd>e ~/.config/nvim/lua/chadrc.lua<CR>" },
    },
  },
}

return M
