-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "flexoki",
  integrations = { "render-markdown" },

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

-- Packages installed by :MasonInstallAll. NvChad only discovers conform
-- formatters on its own (via `nvchad.mason.get_pkgs`), not the servers enabled
-- in lua/configs/lspconfig.lua, so list both here.
M.mason = {
  pkgs = {
    -- language servers (keep in sync with lua/configs/lspconfig.lua)
    "clangd",
    "gopls",
    "jdtls",
    "lua-language-server",
    "pyright",
    -- formatters (keep in sync with lua/configs/conform.lua)
    "stylua",
    "isort",
    "black",
    "gofumpt",
    "golines",
  },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
