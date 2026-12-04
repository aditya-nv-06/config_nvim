**This repository is an NvChad-based Neovim configuration.**

- NvChad is loaded as a plugin, and this config imports its options, mappings, and UI defaults.
- So you can delete the .git from this repo ( when you clone it locally ) or fork it :)

## IDE-style UI features

- Modern top bar and tab experience via **bufferline** + **lualine winbar**
- Enhanced bottom status line via **lualine**
- Styled file explorer via **nvim-tree**
- Improved Telescope UI defaults for a cleaner fuzzy-finder workflow

## Keybindings

- Custom keymaps are documented in [KEYBINDINGS.md](./KEYBINDINGS.md)

# Credits

1) Lazyvim starter https://github.com/LazyVim/starter as nvchad's starter was inspired by Lazyvim's . It made a lot of things easier!

## Language support

- **LSP**: JavaScript/TypeScript, HTML/CSS, JSON, Python, Go, Rust, C/C++, Lua, Prisma, Markdown, YAML, Terraform, Ansible, Bash, and Docker
- **Formatting**: Prettier, Ruff format/import sorting, goimports/gofumpt, rustfmt, clang-format, Stylua, terraform fmt, and shfmt; format on save is enabled
- **Linting**: ESLint, Ruff, Markdownlint, TFLint, hadolint, ShellCheck, and actionlint; YAML and Ansible diagnostics come from their language servers
- **Completion**: LSP, paths, buffer words, and LuaSnip snippets, with friendly-snippets and menu-aware Tab/Shift-Tab behavior
- **UI**: buffer tabs, a global statusline, file-context winbar, diagnostics, and a left-side file explorer
- **Mason tool installer** installs the configured language servers, formatters, and linters
- **Requirements**: Neovim 0.12+, a C compiler, and system `clang-format`/`rustfmt`; Mason installs `tree-sitter-cli` for parser setup
- **Font**: GUI font is set to JetBrainsMono Nerd Font; select the same font and enable ligatures in your terminal for terminal Neovim
