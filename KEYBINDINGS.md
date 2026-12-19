# Neovim Keybinding Reference

The leader key is **Space**. This config uses a Doom Emacs-inspired command layout: start with Space and WhichKey shows the available groups and actions. `Normal`, `Insert`, `Visual`, and `Terminal` identify the mode in which a mapping works. Neovim's built-in motions and commands are not listed here.

## Space menu

| Prefix | Group |
|---|---|
| `<leader>f` | Files and file browser |
| `<leader>p` | Project files and search |
| `<leader>s` | Search buffers, help, marks, and project text |
| `<leader>b` | Buffers |
| `<leader>w` | Windows and tabs |
| `<leader>c` | Code actions, rename, and formatting |
| `<leader>d` | Diagnostics |
| `<leader>x` | Trouble lists |
| `<leader>g` | Git |
| `<leader>o` | Open tools, including the terminal |

Press **Space** and pause to see the menu. Prefixes and descriptions are attached to mappings, so plugin commands appear as their plugins load.

## Everyday editing

| Mode | Key | Action |
|---|---|---|
| Normal | `;` | Enter command mode (`:`) |
| Insert | `jk` | Return to Normal mode |
| Normal / Insert | `<C-s>` | Save current file |
| Normal | `<C-c>` | Copy the whole current file to the system clipboard |
| Normal | `<Esc>` | Clear search highlighting |
| Insert | `<C-b>` / `<C-e>` | Move to beginning / end of line when completion docs/menu do not use the key |
| Insert | `<C-h>` / `<C-l>` | Move left / right |
| Insert | `<C-j>` / `<C-k>` | Move down / up |
| Normal | `<leader>n` | Toggle line numbers |
| Normal | `<leader>rn` | Toggle relative line numbers |
| Normal / Visual | `<leader>/` | Toggle comment on line or selection |
| Normal | `<leader>ch` | Open NvChad cheatsheet |
| Normal | `<leader>wK` | Show all mappings in WhichKey |
| Normal | `<leader>wk` | Search mappings in WhichKey |

## Clipboard

Neovim is configured to use the terminal's OSC 52 clipboard provider. With `unnamedplus`, regular yanks also use the system clipboard.

| Mode | Key | Action |
|---|---|---|
| Normal / Visual | `<leader>y` | Yank text to the system clipboard |
| Normal / Visual | `<leader>Y` | Paste from the system clipboard |

## Buffers, windows, and quitting

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>b` | Create a new buffer |
| Normal | `<leader>x` | Close current buffer (NvChad) |
| Normal | `<leader>bd` | Close current buffer |
| Normal | `<leader>bo` | Close other unmodified buffers; modified buffers stay open |
| Normal | `<Tab>` / `<S-Tab>` | Next / previous buffer (NvChad) |
| Normal | `<S-l>` / `<S-h>` | Next / previous buffer |
| Normal | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move to left / below / above / right window |
| Normal | `<leader>ws` | Create horizontal split |
| Normal | `<leader>wv` | Create vertical split |
| Normal | `<leader>wt` | Move current window into a new tab |
| Normal | `<leader>wc` | Close current split |
| Normal | `<leader>wo` | Close other splits |
| Normal | `<leader>tn` | Create a tab |
| Normal | `<leader>tc` | Close current tab |
| Normal | `<leader>tj` / `<leader>tk` | Next / previous tab |
| Normal | `<leader>q` | Quit current window; quits Neovim if it is the last window |
| Normal | `<leader>qa` | Quit Neovim |

### Built-in window controls

These are Neovim defaults and work alongside the leader shortcuts above.

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-w>s` / `<C-w>v` | Create horizontal / vertical split |
| Normal | `<C-w>h` / `<C-w>j` / `<C-w>k` / `<C-w>l` | Move to left / below / above / right window |
| Normal | `<C-w>c` / `<C-w>o` | Close current / all other windows |
| Normal | `<C-w>=` | Make split sizes equal |
| Normal | `<C-w>+` / `<C-w>-` | Increase / decrease window height |
| Normal | `<C-w>>` / `<C-w><` | Increase / decrease window width |
| Normal | `<C-w>T` | Move the current window to a new tab |

### Built-in tab controls

| Mode | Key or command | Action |
|---|---|---|
| Normal | `gt` / `gT` | Next / previous tab |
| Normal | `[count]gt` | Go to tab number `count` (for example, `2gt`) |
| Command line | `:tabnew` | Create a tab |
| Command line | `:tabclose` | Close current tab |
| Command line | `:tabmove [count]` | Move current tab to a position |

Quit and close commands respect unsaved changes and prompt before discarding anything.

## File explorer and search

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-n>` | Toggle the file explorer |
| Normal | `<leader>e` | Focus the file explorer |
| Normal | `<leader>fd` | Browse the working directory in a file-list buffer |
| Normal | `<leader>fD` | Browse the current file's directory |
| Normal | `<leader>ff` | Find files |
| Normal | `<leader>fa` | Find hidden and ignored files |
| Normal | `<leader>fg` / `<leader>fw` | Search text across files |
| Normal | `<leader>fc` | Search for the word under the cursor |
| Normal | `<leader>fr` / `<leader>fo` | Find recent files |
| Normal | `<leader>fp` | Find recent files |
| Normal | `<leader>fz` | Search within the current file |
| Normal | `<leader>sh` | Search help tags |
| Normal | `<leader>sg` | Search project text |
| Normal | `<leader>sw` | Search for the word under the cursor |
| Normal | `<leader>sb` | Search open buffers |
| Normal | `<leader>sm` | Search marks |
| Normal | `<leader>pf` / `<leader>ps` | Project files / project text search |
| Normal | `<leader>.` | Find a file (Doom-style quick find) |
| Normal | `<leader>,` | Switch buffer |
| Normal | `<leader>fz` | Search within the current file |
| Normal | `<leader>fb` | Find open buffers |
| Normal | `<leader>fo` | Find recent files |
| Normal | `<leader>fh` | Search help tags |
| Normal | `<leader>ma` | Find marks |
| Normal | `<leader>cm` | Browse Git commits |
| Normal | `<leader>gt` | Browse Git status |
| Normal | `<leader>th` | Open the NvChad theme picker |

Inside Telescope, use `<C-j>` / `<C-k>` to move through results, `<C-q>` to send results to the quickfix list, and `q` to close the picker. In the Oil directory buffer, press `<CR>` to open an entry, `-` to go to the parent directory, `~` to change the tab working directory to the current directory, and `g?` for the full key list. You can also run `:Oil {path}` to browse a specific folder.

## Completion and snippets

| Mode | Key | Action |
|---|---|---|
| Insert | `<C-Space>` | Open completion menu manually |
| Insert | `<C-n>` / `<C-p>` | Open completion if closed; otherwise select next / previous item |
| Insert | `<Up>` / `<Down>` | Select previous / next completion |
| Insert | `<C-e>` | Close completion menu |
| Insert | `<CR>` | Confirm the selected completion; does not auto-select |
| Insert | `<C-y>` | Confirm the selected completion |
| Insert / Select | `<Tab>` | Next completion; otherwise expand or jump through snippet fields; otherwise trigger completion after a word |
| Insert / Select | `<S-Tab>` | Previous completion or jump to the previous snippet field |
| Insert | `<C-d>` | Open documentation for the selected completion |
| Insert | `<C-f>` / `<C-b>` | Scroll completion documentation down / up |
| Command line | `<Tab>` / `<C-z>` | Open or select next command/search completion |
| Command line | `<S-Tab>` | Select previous command/search completion |
| Command line | `<Up>` / `<Down>` or `<C-k>` / `<C-j>` | Select previous / next item when the completion menu is open; otherwise keep normal history navigation |
| Command line | `<C-n>` / `<C-p>` | Select next / previous item when the completion menu is open |
| Command line | `<C-e>` | Close completion menu |
| Command line | `<C-y>` | Confirm selected completion |

LSP and snippets have priority. Buffer-word suggestions wait for a five-character prefix and are limited to three items. Completion documentation stays closed until `<C-d>` to keep the menu responsive.

## Language server

These mappings are available in buffers with an attached language server. `K` shows hover documentation and any signature information the server provides.

| Mode | Key | Action |
|---|---|---|
| Normal | `gd` | Go to definition |
| Normal | `gD` | Go to declaration |
| Normal | `gr` | Find references |
| Normal | `gI` | Go to implementation |
| Normal | `<leader>D` | Go to type definition |
| Normal | `K` | Show hover documentation and signature |
| Normal | `<leader>ca` | Code actions |
| Normal | `<leader>lr` | Rename symbol |
| Normal | `<leader>ra` | Rename using NvChad's rename UI |
| Normal | `<leader>wa` | Add workspace folder |
| Normal | `<leader>wr` | Remove workspace folder |
| Normal | `<leader>wl` | List workspace folders |
| Normal | `<leader>uh` | Toggle inlay hints |
| Normal | `<leader>ds` | Send diagnostics to the location list |

## Diagnostics

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>xx` | Toggle all diagnostics in Trouble |
| Normal | `<leader>xX` | Toggle current-buffer diagnostics in Trouble |
| Normal | `<leader>cs` | Toggle document symbols in Trouble |
| Normal | `<leader>cl` | Toggle LSP references/definitions in Trouble |
| Normal | `<leader>xL` | Toggle location list in Trouble |
| Normal | `<leader>xQ` | Toggle quickfix list in Trouble |

## Formatting, terminals, and tools

| Mode | Key | Action |
|---|---|---|
| Normal / Visual | `<leader>fm` | Format current file or selection |
| Normal | `<leader>cf` | Format current buffer |
| Normal | `<leader>cr` | Rename symbol |
| Normal | `<leader>ca` | Code action |
| Normal | `<leader>dd` | Show diagnostics on current line |
| Normal | `<leader>dn` / `<leader>dp` | Next / previous diagnostic |
| Normal | `<leader>dt` | Toggle diagnostics list |
| Normal | `<leader>ot` or `<leader>'` | Toggle the integrated bottom terminal |
| Terminal | `<C-\\><C-n>` | Leave terminal input mode |
| Command line | `:TerminalToggle` | Toggle the integrated terminal |
| Normal | `<leader>lg` | Open LazyGit |
| Normal | `<leader>gg` | Open LazyGit |
| Normal | `<leader>mp` | Toggle Markdown preview |
| Normal | `<leader>mo` | Open Markdown preview |
| Normal | `<leader>ms` | Stop Markdown preview |

The terminal uses Neovim's built-in shell terminal. Type shell commands in it as you would in a regular terminal; toggling it hides the window while keeping a running shell available for the next toggle.
| Normal (C++ buffer under a `dsa*` folder) | `<leader>rr` | Compile and run using `input.txt`, then show actual output; otherwise opens an interactive terminal |
| Normal (C++ buffer under a `dsa*` folder) | `<leader>rt` | Run test cases and report pass count plus details for failures |
| Normal (C++ buffer under a `dsa*` folder) | `<leader>cpw` | Start or stop the DSA stopwatch |
| Normal (C++ buffer under a `dsa*` folder) | `<leader>cpt` | Start a DSA countdown timer in minutes |
| Normal (C++ buffer under a `dsa*` folder) | `<leader>cpr` | Reset the countdown to its original duration |

### C++ practice runner

The runner is enabled only for C++ files inside a directory whose name starts with `dsa` (for example, `dsa`, `dsa-practice`, or a subfolder inside either). Its mappings appear only in those buffers. It uses C++17 with optimization and common warnings, and saves the executable under Neovim's cache directory. `<leader>cpw` toggles a stopwatch and reports elapsed time when stopped; `<leader>cpt` prompts for a countdown duration in minutes (decimals are allowed), and `<leader>cpr` resets it to its original duration. The `:CPStopwatch`, `:CPTimer`, and `:CPResetTimer` commands provide the same actions. `<leader>rr` runs beside-source `input.txt` and displays actual output in a split; if that file is missing, it opens an interactive terminal. For `:CPTest`, add matching `[test_case1]`, `[test_case2]`, … `[test_caseN]` sections inside the source file's section in both `input.txt` and `output.txt`. Any number of numbered cases is supported, and each case can contain multiple lines. The runner matches sections by name and reports duplicate or missing input/output sections as failures. If named sections are omitted, each non-empty input line is one case; use `---` to separate multi-line input cases. Results appear in a split in the current tab with total, passed, and failed counts visible at the top. Share one pair of files across C++ programs by adding a section named after each source file to both files:

```text
// input.txt
[sum.cpp]
[test_case1]
2 3
[test_case2]
4 5
[product.cpp]
[test_case1]
2 3
[test_case2]
4 5
```

```text
// output.txt (expected results)
[sum.cpp]
[test_case1]
5
[test_case2]
9
[product.cpp]
[test_case1]
6
[test_case2]
20
```

The runner uses only the section matching the current C++ filename. Files without sections still work as a single shared case. For separate runs, create `tests/<case-name>/input.txt` and `tests/<case-name>/output.txt`; those files can also use source-name sections. `<leader>rt` reports the passed/total count. Failed cases and their expected/actual output or runtime errors appear in a result split in the current tab. Output comparison ignores trailing spaces on lines and extra blank lines at the end.

Commands `:CPRun` and `:CPTest` provide the same actions. A C++ compiler (`g++` or `clang++`) must be available on `PATH`.

## Quick reminders

- `<leader>` means **Space**. For example, `<leader>ff` is `Space`, then `f`, then `f`.
- `<C-x>` means hold **Control** and press `x`; `<S-Tab>` means **Shift+Tab**; `<A-h>` means **Alt+h**.
- The same key can do different things by mode. For example, `<C-n>` toggles the explorer in Normal mode and selects the next completion in Insert mode.
- Some mappings are buffer-local and only appear after the matching plugin or language server loads.
