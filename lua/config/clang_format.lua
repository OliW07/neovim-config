local M = {}

function M.command()
  if vim.fn.executable 'clang-format' == 1 then
    return 'clang-format'
  end
  return vim.fs.joinpath(vim.fn.stdpath 'data', 'mason', 'bin', 'clang-format')
end

function M.style_arg(path, bufnr)
  if vim.fs.find({ '.clang-format', '_clang-format' }, { path = vim.fs.dirname(path), upward = true, type = 'file' })[1] then
    return '--style=file'
  end

  local options = bufnr and vim.bo[bufnr] or vim.go
  local width = options.softtabstop
  if width < 0 then
    width = options.shiftwidth
  end
  if width == 0 then
    width = options.tabstop
  end
  return ('--style={BasedOnStyle: LLVM, IndentWidth: %d, TabWidth: %d, UseTab: %s}'):format(
    width,
    options.tabstop,
    options.expandtab and 'Never' or 'ForIndentation'
  )
end

return M
