local M = {}

function M.build(source, callback)
  local compiler = vim.fn.executable("g++") == 1 and "g++" or "clang++"
  if vim.fn.executable(compiler) ~= 1 then
    vim.notify("Install g++ or clang++ to use the C++ runner", vim.log.levels.ERROR, { title = "C++ practice" })
    return
  end

  local cache = vim.fn.stdpath("cache") .. "/cp"
  vim.fn.mkdir(cache, "p")
  local binary = cache .. "/" .. vim.fn.sha256(vim.fn.fnamemodify(source, ":p"))
  vim.notify("Compiling with " .. compiler .. "…", vim.log.levels.INFO, { title = "C++ practice" })

  vim.system({ compiler, "-std=c++17", "-O2", "-pipe", "-Wall", "-Wextra", source, "-o", binary }, { text = true }, function(result)
    vim.schedule(function()
      if result.code ~= 0 then
        vim.notify(result.stderr ~= "" and result.stderr or "Compilation failed", vim.log.levels.ERROR, { title = "C++ practice" })
        return
      end
      callback(binary, vim.fn.fnamemodify(source, ":h"))
    end)
  end)
end

return M
