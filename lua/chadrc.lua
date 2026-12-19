-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "carbonfox",
	transparency = true,
	hl_override = {
		Normal = { fg = "#c0caf5", bg = "NONE" },
		NormalFloat = { fg = "#c0caf5", bg = "NONE" },
		FloatBorder = { fg = "#7aa2f7", bg = "NONE" },
		Pmenu = { fg = "#c0caf5", bg = "NONE" },
		PmenuSel = { fg = "#c0caf5", bg = "NONE", bold = true, underline = true },
		PmenuBorder = { fg = "#414868", bg = "NONE" },
		CmpItemAbbrMatch = { fg = "#7dcfff", bold = true },
		CmpItemAbbrMatchFuzzy = { fg = "#7dcfff", bold = true },
		CmpItemKind = { fg = "#bb9af7" },
		CmpItemMenu = { fg = "#565f89", italic = true },
		DiagnosticVirtualTextError = { fg = "#f7768e", bg = "NONE" },
		DiagnosticVirtualTextWarn = { fg = "#e0af68", bg = "NONE" },
		TelescopeBorder = { fg = "#414868", bg = "NONE" },
		TelescopePromptBorder = { fg = "#7aa2f7", bg = "NONE" },
		TelescopePromptTitle = { fg = "#7aa2f7", bg = "NONE", bold = true },
		TelescopeResultsTitle = { fg = "#7dcfff", bg = "NONE", bold = true },
		TelescopePreviewTitle = { fg = "#9ece6a", bg = "NONE", bold = true },
		TelescopeSelection = { fg = "#c0caf5", bg = "NONE", bold = true, underline = true },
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
