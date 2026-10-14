require "nvchad.options"

-- add yours here!

-- Ensure user-installed tools (c_formatter_42, etc.) are discoverable by
-- conform.nvim and other plugins even outside a login shell.
vim.env.PATH = vim.env.HOME .. "/.local/bin:" .. vim.env.PATH

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
