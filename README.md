# Neovim configuration

Modal text editor config, built on [NvChad](https://nvchad.com/) with
[lazy.nvim](https://github.com/folke/lazy.nvim) for plugin management.

## Structure

```
init.lua              entry point, sets runtimepath and loads lazy.nvim
lua/configs/lazy.lua  plugin declarations (the main file to edit)
lua/chadrc.lua        NvChad theme, options and LSP formatting
lua/configs/          LSP, conform (formatter), treesitter
lua/plugins/          extra plugin specs, commented out by default
lua/mappings.lua      custom keybindings
lua/autocmds.lua      autocommands
lazy-lock.json        pinned plugin versions
```

Plugins live in `~/.local/share/nvim/lazy` and are not tracked here. They are
installed on first launch from the specs in `lua/configs/lazy.lua`.

## Install

Clone to `~/.config/nvim`, then open it once so the plugins install:

```bash
git clone <this-repo> ~/.config/nvim
nvim
```

To pin the currently installed set of plugins, run `:Lazy save` and commit the
resulting `lazy-lock.json`.

## Format

[stylua](https://github.com/JohnnyMorganz/StyLua) is configured via
`.stylua.toml`. Run it after editing Lua files:

```bash
stylua ~/.config/nvim
```
