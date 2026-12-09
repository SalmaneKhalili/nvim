<div align="center">
	  <img src="https://github.com/neovim/neovim/blob/master/runtime/nvim.png" alt="Neovim">
</div>
<div align="center">
<div>
Custom <a href="https://neovim.io/">Neovim</a> config using <a href="https://github.com/NvChad/NvChad">NvChad</a> as a base.
</div>
<p></p>
    	<a href="https://github.com/SalmaneKhalili/nvim#features-on-top-of-nvchads">Features</a>
  <span> • </span>
       	<a href="https://github.com/SalmaneKhalili/nvim#formatters">Formatters</a>
  <span> • </span>
       	<a href="https://github.com/SalmaneKhalili/nvim#screenshots">Screenshots</a>
  <span> • </span>
	<a href="https://github.com/SalmaneKhalili/nvim#install">Install</a>
  <span> • </span>
        <a href="https://nvchad.com/docs/config/walkthrough">Docs</a>
  <p></p>
</div>

### Features (on top of [NvChad's](https://nvchad.com/#/docs/features))
* [**Conform**](https://github.com/stevearc/conform.nvim): asynchronous formatting **on save** (`format_on_save`, with LSP fallback).
* [**42norm**](https://github.com/MoulatiMehdi/42norm.nvim): 42 school norminette diagnostics for C/C++.
* [**Nvim-treesitter**](https://github.com/nvim-treesitter/nvim-treesitter): better syntax highlighting (`main` branch; requires the `tree-sitter` CLI).
* **Insert-mode escape**: `jk` maps to `<ESC>`.
* [**Lspconfig**](https://github.com/neovim/nvim-lspconfig): language server configuration (`lua_ls`, `pyright`, `clangd`, `gopls`, `jdtls`; each enabled only when its executable is present).
* [**Render-markdown**](https://github.com/MeanderingProgrammer/render-markdown.nvim): rendered markdown in the editor.
* [**NvChad UI**](https://github.com/NvChad/ui): `flexoki` theme, with the conflicting `nvzone/menu` plugin disabled.

### Formatters
`conform.nvim` formats on `BufWritePre`. Per filetype:

| Filetype | Formatter(s) | Installed by |
| --- | --- | --- |
| Lua | `stylua` | Mason |
| C / C++ | `c_formatter_42` | pip (not in the Mason registry) |
| Go | `gofumpt`, `golines` | Mason |
| Python | `isort`, `black` | Mason |
| Java | `jdtls` (LSP fallback) | Mason |

Formatting is skipped for a filetype with no formatter, unless an LSP that supports formatting is attached.

### Screenshots
> Captured before the switch to the `flexoki` theme, so colors may differ.

<img width="1920" height="1080" alt="screenshot_2026-09-29-2313" src="https://github.com/user-attachments/assets/5ca19bea-a7ee-4478-8784-86b2d68bbc31" />
<img width="1920" height="1080" alt="screenshot_2026-09-29-2308" src="https://github.com/user-attachments/assets/eb860c07-ea35-4774-ad23-2d08277e33a7" />
<img width="1920" height="1080" alt="screenshot_2026-09-29-2305" src="https://github.com/user-attachments/assets/248a9d92-ec38-450a-b3ac-69499c27f720" />


### Install

Requirements:

* **Neovim 0.11+** — this config uses `vim.lsp.enable`, `vim.uv`, and the `main` branch of `nvim-treesitter`. Tested on 0.12.7.
* **git** — used by lazy.nvim to bootstrap and clone plugins.
* **Tree-sitter CLI 0.25+** on `$PATH` — the `main` branch of `nvim-treesitter` builds parsers with it.
* A **C compiler** — needed to build the tree-sitter parsers.

Back up any existing state, then clone the repo:

```sh
# plugins, Mason packages, base46 cache
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null

# swap files, ShaDa, logs (optional, but recommended for a clean switch)
mv ~/.local/state/nvim ~/.local/state/nvim.bak 2>/dev/null

git clone git@github.com:SalmaneKhalili/nvim.git ~/.config/nvim
```

Then pick one of the two paths below.

#### Quick install (recommended)

```sh
cd ~/.config/nvim
./scripts/install.sh            # add --dry-run to preview
```

The script installs `c_formatter_42`, the lazy.nvim plugins, the Mason packages from `lua/chadrc.lua` (`M.mason.pkgs`), and the tree-sitter parsers used by this config. Open nvim when it finishes.

#### Manual install

Start nvim and wait for lazy.nvim to finish installing plugins, then install the Mason packages:

```
:MasonInstallAll
```

The C formatter is **not** in the Mason registry, so install it separately:

```sh
python3 -m pip install --user c_formatter_42
```

`lua/options.lua` prepends `~/.local/bin` to `$PATH`, so the binary is found without a login shell.

Finally, install the tree-sitter parsers (the config uses the `main` branch, where `ensure_installed` is ignored):

```
:TSInstall c go gomod gosum gowork cmake make json yaml toml bash lua python
```
