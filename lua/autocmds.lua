require "nvchad.autocmds"

-- Keep the LSP log bounded. Pyright used to crash under the old Node 12 and
-- dump its entire JS bundle to stderr on every start, leaving ~70 MB logs.
local function trim_lsp_log()
  local ok, path = pcall(vim.lsp.log.get_filename)
  if not ok or not path then
    return
  end
  local stat = vim.uv.fs_stat(path)
  if stat and stat.size > 5 * 1024 * 1024 then
    local fd = vim.uv.fs_open(path, "w", 420)
    if fd then
      vim.uv.fs_close(fd)
    end
  end
end

-- Run once after startup, and again when returning to the editor, so a long
-- session cannot grow the log without bound.
vim.schedule(trim_lsp_log)
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained" }, {
  desc = "trim-lsp-log",
  callback = trim_lsp_log,
})
