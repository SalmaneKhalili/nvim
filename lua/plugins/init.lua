return {
  {
    "stevearc/conform.nvim",
    -- Required: `defaults.lazy = true` in configs/lazy.lua means a spec with
    -- no trigger is NEVER loaded, so format_on_save silently did nothing.
    -- The starter ships this line commented out.
    event = { "BufWritePre", "BufReadPost" },
    -- Function form so that configs/conform.lua can `require("conform")` to
    -- register the custom c_formatter_42 definition. A plain table would be
    -- evaluated while the spec is registered, before the plugin is loadable.
    opts = function()
      return require "configs.conform"
    end,
  },

  -- NvChad imports both `nvzone/menu` and `folke/which-key.nvim`, and both are
  -- hooked to the <leader> prefix, so two leader-key popups render at once.
  -- which-key wins: it is current (v3), while nvchad.menu belongs to the v2.5
  -- core. Nothing in NvChad's Lua requires "nvchad.menu", so dropping the spec
  -- is enough.
  --
  -- `nvzone/volt` is deliberately KEPT: minty does `require("volt")` and backs
  -- the :Huefy/:Shades colorscheme pickers used by <leader>th.
  { "nvzone/menu", enabled = false },

  -- 42 school norm for C. Formatting is NOT done here: conform already runs
  -- c_formatter_42 on BufWritePre. This plugin only supplies the norminette
  -- diagnostics, run on BufWritePost so they match what actually got saved.
  --
  -- Note: merely loading this plugin registers a BufWritePre that refreshes
  -- the "Updated:" line of an existing 42 header. It never inserts a header.
  {
    "MoulatiMehdi/42norm.nvim",
    ft = { "c", "cpp" }, -- nvim reports .h as cpp, the plugin maps it back to c
    config = function()
      require("42norm").setup {
        format_on_save = false, -- conform owns this
        header_on_save = false,
        -- Off by default upstream: it spawns the norminette python process on
        -- every InsertLeave. Linting on save is enough.
        lint_on_change = false,
        timeout = 5000,
      }

      vim.api.nvim_create_autocmd("BufWritePost", {
        pattern = { "*.c", "*.h" },
        desc = "42 norm: check norminette after save",
        callback = function()
          require("42norm").check_norms()
        end,
      })

      -- 42 norm hard-caps lines at 80 and requires tab indentation. ftplugin
      -- is in disabled_plugins, so this has to be an autocmd rather than a
      -- ftplugin/c.lua. Without expandtab=false, every keypress inserts
      -- spaces and norminette reports SPACE_REPLACE_TAB until the next save.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "c", "cpp" },
        desc = "42 norm: 80 column guide + tab indentation",
        callback = function()
          vim.opt_local.colorcolumn = "80"
          vim.opt_local.expandtab = false
          vim.opt_local.tabstop = 4
          vim.opt_local.softtabstop = 4
          vim.opt_local.shiftwidth = 4
        end,
      })
    end,
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- nvim-treesitter (rewrite / `main` branch). Overrides NvChad's spec, which
  -- still targets the old API: `ensure_installed` is ignored here, and its
  -- build step called :TSInstallAll, which no longer exists.
  --
  -- Requires the `tree-sitter` CLI on $PATH -- parsers are built with
  -- `tree-sitter generate` + `tree-sitter build`. Install parsers once with:
  --   :TSInstall c go gomod gosum gowork cmake make json yaml toml bash
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSInstall", "TSUpdate", "TSUninstall", "TSLog" },
    build = ":TSUpdate",
    config = function()
      -- NvChad's base46 syntax + treesitter highlight groups.
      pcall(function()
        dofile(vim.g.base46_cache .. "syntax")
        dofile(vim.g.base46_cache .. "treesitter")
      end)

      require("nvim-treesitter").setup {
        -- must be on the runtimepath; this is the default, stated explicitly
        install_dir = vim.fn.stdpath "data" .. "/site",
      }
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    opts = {},
  },
}
