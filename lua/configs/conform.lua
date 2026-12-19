local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    vue = { "prettier" },
    svelte = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier", "injected" },
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    prisma = { "prettier" },
    toml = { "taplo" },
    terraform = { "terraform_fmt" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    rust = { "rustfmt" },
    python = { "ruff_organize_imports", "ruff_format" },
    go = { "goimports", "gofumpt" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
  },

  -- Use configured formatter; if unavailable, fallback to the attached LSP formatter.
  format_on_save = {
    timeout_ms = 2000,
    lsp_format = "fallback",
  },
}

return options
