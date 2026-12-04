require "nvchad.autocmds"

vim.filetype.add {
  filename = {
    Jenkinsfile = "groovy",
  },
}

vim.api.nvim_create_autocmd("User", {
  pattern = "GitConflictDetected",
  callback = function()
    vim.notify("Git conflict markers found in this buffer", vim.log.levels.WARN)
  end,
})

