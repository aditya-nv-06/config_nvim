require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
local terminal = require "terminal"

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk","<ESC>")
map("n", "<C-s>", "<cmd>write<cr>", { desc = "Save file" })
map("i", "<C-s>", "<cmd>write<cr>", { desc = "Save file" })

-- OSC 52 provides the system clipboard in terminals such as Alacritty.
map({ "n", "x" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map({ "n", "x" }, "<leader>Y", '"+p', { desc = "Paste from system clipboard" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Use commands so the mappings also work while Telescope is still lazy-loaded.
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>.", "<cmd>Telescope find_files<cr>", { desc = "Find file" })
map("n", "<leader>fa", "<cmd>Telescope find_files hidden=true no_ignore=true follow=true<cr>", { desc = "Find all files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Search project text" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find open buffers" })
map("n", "<leader>,", "<cmd>Telescope buffers<cr>", { desc = "Switch buffer" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Search help tags" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<cr>", { desc = "Find recent files" })
map("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "Search word under cursor" })
map("n", "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<cr>", { desc = "Search current file" })
map("n", "<leader>sm", "<cmd>Telescope marks<cr>", { desc = "Search marks" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>sh", "<cmd>Telescope help_tags<cr>", { desc = "Search help" })
map("n", "<leader>sg", "<cmd>Telescope live_grep<cr>", { desc = "Search project" })
map("n", "<leader>sw", "<cmd>Telescope grep_string<cr>", { desc = "Search word under cursor" })
map("n", "<leader>sb", "<cmd>Telescope buffers<cr>", { desc = "Search buffers" })
map("n", "<leader>sp", "<cmd>Telescope oldfiles<cr>", { desc = "Search recent files" })
map("n", "<leader>pf", "<cmd>Telescope find_files<cr>", { desc = "Project files" })
map("n", "<leader>ps", "<cmd>Telescope live_grep<cr>", { desc = "Project search" })
map("n", "<leader>pp", "<cmd>Telescope oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>e", "<cmd>NvimTreeFocus<cr>", { desc = "Focus file tree" })
map("n", "<leader>c", "<Nop>", { desc = "Code" })
map("n", "<leader>d", "<Nop>", { desc = "Diagnostics" })
map("n", "<leader>f", "<Nop>", { desc = "Files" })
map("n", "<leader>g", "<Nop>", { desc = "Git" })
map("n", "<leader>p", "<Nop>", { desc = "Project" })
map("n", "<leader>s", "<Nop>", { desc = "Search" })
map("n", "<leader>w", "<Nop>", { desc = "Windows" })
map("n", "<leader>x", "<Nop>", { desc = "Diagnostics and lists" })
map("n", "<leader>o", "<Nop>", { desc = "Open tools" })
map("n", "<leader>ot", terminal.toggle, { desc = "Toggle integrated terminal" })
map("n", "<leader>'", terminal.toggle, { desc = "Toggle integrated terminal" })
map("n", "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

-- Explorer / Tools
map("n", "<leader>fm", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format current file" })
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>dn", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>dp", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "<leader>dt", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Toggle diagnostics list" })
map("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })

-- Buffers
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Close current buffer" })
map("n", "<leader>wc", "<cmd>close<cr>", { desc = "Close current split" })
map("n", "<leader>wo", "<cmd>only<cr>", { desc = "Close other splits" })
map("n", "<leader>ws", "<cmd>split<cr>", { desc = "Create horizontal split" })
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "Create vertical split" })
map("n", "<leader>wt", "<cmd>tab split<cr>", { desc = "Move split to a new tab" })
map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "Create tab" })
map("n", "<leader>tc", "<cmd>tabclose<cr>", { desc = "Close current tab" })
map("n", "<leader>tj", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<leader>tk", "<cmd>tabprevious<cr>", { desc = "Previous tab" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit current window" })
map("n", "<leader>qa", "<cmd>qa<cr>", { desc = "Quit Neovim" })
map("n", "<leader>bo", function()
  local current = vim.api.nvim_get_current_buf()
  local skipped = {}

  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    if bufnr ~= current and vim.api.nvim_buf_is_loaded(bufnr) and vim.bo[bufnr].buflisted then
      local ok = pcall(vim.api.nvim_buf_delete, bufnr, { force = false })
      if not ok and vim.bo[bufnr].modified then
        table.insert(skipped, vim.api.nvim_buf_get_name(bufnr))
      end
    end
  end

  if #skipped > 0 then
    vim.notify("Kept modified buffers open: " .. table.concat(skipped, ", "), vim.log.levels.WARN)
  end
end, { desc = "Close other unmodified buffers" })

