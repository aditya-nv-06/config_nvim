**A Doom Emacs-inspired Neovim configuration, built on NvChad.**

- NvChad is loaded as a plugin, and this config imports its options, mappings, and UI defaults.
- Space is the command key: which-key reveals grouped file, project, search, code, Git, window, and diagnostics commands as you type.
- Telescope, Trouble, Oil, and LazyGit provide the main navigation and project workflow, with a dashboard for starting sessions.
- So you can delete the .git from this repo ( when you clone it locally ) or fork it :)

## IDE-style UI features

- Buffer tabs via **bufferline**
- Enhanced bottom status line via **lualine**
- File navigation via **nvim-tree** and a Dired-style directory buffer via **oil.nvim**
- Improved Telescope UI defaults for a cleaner fuzzy-finder workflow

## Keybindings

- Custom keymaps and the Space menu are documented in [KEYBINDINGS.md](./KEYBINDINGS.md)

# Credits

1) Lazyvim starter https://github.com/LazyVim/starter as nvchad's starter was inspired by Lazyvim's . It made a lot of things easier!

## Language support

- **LSP**: JavaScript/TypeScript, HTML/CSS, JSON, Python, Go, Rust, C/C++, Lua, Prisma, Markdown, YAML, Terraform, Ansible, Bash, and Docker
- **Formatting**: Prettier (including Markdown code blocks), Ruff format/import sorting, goimports/gofumpt, rustfmt, clang-format, Stylua, Taplo for TOML, Terraform fmt, and shfmt; format on save is enabled
- **Linting**: ESLint, Ruff, Markdownlint, TFLint, hadolint, ShellCheck, and actionlint; YAML and Ansible diagnostics come from their language servers
- **Completion**: LSP, paths, buffer words, and LuaSnip snippets, with friendly-snippets and menu-aware Tab/Shift-Tab behavior
- **UI**: buffer tabs, a global statusline, diagnostics, and a left-side file explorer
- **Mason tool installer** installs the configured language servers, formatters, and linters
- **C++ practice runner (nvim-cpp plugin)**: In C++ files inside a folder beginning with `dsa`, `<leader>rr` runs the matching `[source.cpp]` section from a shared `input.txt`; `<leader>rt` runs named `[test_caseN]` sections separately and compares matching sections in `output.txt`. Pass/fail counts and mismatches appear in a split in the current tab. See [KEYBINDINGS.md](./KEYBINDINGS.md).

- **Requirements**: Neovim 0.12+, a C compiler, and system `clang-format`/`rustfmt`; Mason installs `tree-sitter-cli` for parser setup
- **Font**: GUI font is set to JetBrainsMono Nerd Font; select the same font and enable ligatures in your terminal for terminal Neovim

### C++ test case example

These shared files run two cases for `hello.cpp`:

```text
# input.txt
[hello.cpp]
[test_case1]
20
[test_case2]
30
```

```text
# output.txt
[hello.cpp]
[test_case1]
hello world
20
[test_case2]
hello world!
30
```

Press **Space+rt** in `hello.cpp` to run both cases separately and compare each result with the matching named output. Each case can contain multiple lines. For unnamed tests, non-empty input lines are treated as cases; `---` separates multi-line cases.
