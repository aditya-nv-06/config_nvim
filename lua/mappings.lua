 require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk","<ESC>")

-- OSC 52 provides the system clipboard in terminals such as Alacritty.
map({ "n", "x" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map({ "n", "x" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
-- Example mapping for mapping.lua
map("n", "<leader>mp", "<CMD>MarkdownPreviewToggle<CR>", { desc = "Toggle Markdown Preview" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Use commands so the mappings also work while Telescope is still lazy-loaded.
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fa", "<cmd>Telescope find_files hidden=true no_ignore=true follow=true<cr>", { desc = "Find all files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Search project text" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find open buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Search help tags" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<cr>", { desc = "Find recent files" })
map("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "Search word under cursor" })

-- Explorer / Tools
map("n", "<leader>fm", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format current file" })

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
