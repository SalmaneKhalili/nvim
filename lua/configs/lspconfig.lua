require("nvchad.configs.lspconfig").defaults()

-- Only enable servers that are actually installed, otherwise nvim blocks on
-- "Spawning language server ... failed / Press ENTER" every time you open a
-- matching filetype. Keep this list in sync with what `:Mason` shows installed.
--
--   C      -> clangd
--   Go     -> gopls
--   Python -> pyright
--   Java   -> jdtls
--   Lua    -> lua_ls
local servers = { "lua_ls", "pyright", "clangd", "gopls", "jdtls" }
vim.lsp.enable(servers)

-- `ts_ls` used to be in this list and has been removed: it was never used.
--
-- `java-language-server` is also installed under mason but is NOT enabled --
-- it is the older Oracle server. jdtls (Eclipse JDT) is the one that knows
-- about Maven/Gradle, refactorings and completions. Leaving the old one off
-- avoids two servers racing to attach to the same buffer.
--
-- Not installed, so not enabled. Add after `:MasonInstall <pkg>`:
--   vscode-html-language-server -> html
--   vscode-css-language-server  -> cssls
--   jupytext                    -> jupyter notebooks (optional)

-- read :h vim.lsp.config for changing options of lsp servers
