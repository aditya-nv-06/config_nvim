local languages = {
  "bash",
  "c",
  "cpp",
  "css",
  "dockerfile",
  "go",
  "groovy",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "make",
  "prisma",
  "python",
  "rust",
  "sql",
  "terraform",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

local treesitter = require("nvim-treesitter")

treesitter.setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

local install_attempts = 0
local function install_parsers()
  if vim.fn.executable("tree-sitter") == 1 then
    treesitter.install(languages)
    return
  end

  install_attempts = install_attempts + 1
  if install_attempts < 30 then
    vim.defer_fn(install_parsers, 2000)
  else
    vim.notify("Tree-sitter parsers need tree-sitter-cli. Run :MasonInstall tree-sitter-cli, then :TSInstallConfigured.", vim.log.levels.WARN)
  end
end

vim.api.nvim_create_user_command("TSInstallConfigured", function()
  treesitter.install(languages)
end, { desc = "Install configured Tree-sitter parsers" })

install_parsers()

vim.api.nvim_create_autocmd("FileType", {
  callback = function(event)
    pcall(vim.treesitter.start, event.buf)
  end,
})
