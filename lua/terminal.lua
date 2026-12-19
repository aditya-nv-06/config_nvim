local M = {}
local terminal_buf

local function terminal_is_running(bufnr)
  if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then
    return false
  end

  local job = vim.b[bufnr].terminal_job_id
  return job ~= nil and vim.fn.jobwait({ job }, 0)[1] == -1
end

function M.toggle()
  if terminal_buf and not vim.api.nvim_buf_is_valid(terminal_buf) then
    terminal_buf = nil
  end

  if terminal_buf then
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(win) == terminal_buf then
        vim.api.nvim_set_current_win(win)
        vim.cmd("hide")
        return
      end
    end
  end

  if not terminal_is_running(terminal_buf) then
    terminal_buf = nil
    vim.cmd("botright 12new")
    terminal_buf = vim.api.nvim_get_current_buf()
    vim.fn.termopen(vim.o.shell)
  else
    vim.cmd("botright 12new")
    vim.api.nvim_win_set_buf(0, terminal_buf)
  end

  vim.cmd("startinsert")
end

vim.api.nvim_create_user_command("TerminalToggle", M.toggle, {
  desc = "Toggle the integrated terminal",
})

return M
