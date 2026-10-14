-- Not a conform builtin. `c_formatter_42` is the 42-school C formatter; it
-- reads stdin and writes stdout, which is conform's default, so `stdin` is
-- left implicit. Registered here (rather than in the spec) so the definition
-- sits next to the filetype that uses it.
local conform = require("conform")
conform.formatters.c_formatter_42 = { command = "c_formatter_42", args = {} }

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    -- C -> 42 school norm. Deliberately NOT clang_format: the 42 norm wants
    -- 4-wide tabs, braces on their own line and `return (x);` parens, which
    -- is the exact opposite of clang-format's LLVM style. Running both means
    -- they rewrite each other on every save. c_formatter_42 satisfies
    -- norminette directly; clang-format cannot (it won't add return parens).
    c = { "c_formatter_42" },
    -- Neovim reports .h files as cpp, but 42norm treats them as C.
    -- Mirror the C formatter here so headers are formatted on save too.
    cpp = { "c_formatter_42" },
    -- Go: gofumpt formats, golines wraps long lines.
    -- goimports-reviser is deliberately NOT here: it needs a go.mod to infer
    -- the project name and exits 1 outside a module, which aborts the whole
    -- conform chain. Add it per-project if you want it.
    go = { "gofumpt", "golines" },
    -- Python: isort first, then black. Order matters -- black will not sort
    -- imports, and re-running isort after black would churn the import block
    -- back and forth.
    python = { "isort", "black" },
    -- Java has no entry on purpose. jdtls formats through the LSP, so
    -- `lsp_fallback = true` below picks it up automatically once the server
    -- attaches. Adding a second Java formatter here would mean two formatters
    -- rewriting the same file on every save.
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 1000,
    lsp_fallback = true,
  },
}

return options
