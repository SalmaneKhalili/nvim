<div align="center">
	  <img src="https://raw.githubusercontent.com/neovim/neovim.github.io/master/logos/neovim-logo-300x87.png" alt="Neovim">
</div>
<div align="center">
<div>
Custom <a href="https://neovim.io/">Neovim</a> config using <a href="https://github.com/NvChad/NvChad">NvChad</a> as a base.
</div>
<p></p>
    	<a href="https://github.com/<your-username>/nvim/edit/main/README.md#features">Features</a>
  <span> • </span>
       	<a href="https://github.com/<your-username>/nvim/edit/main/README.md#screenshots">Screenshots</a>
  <span> • </span>
	<a href="https://github.com/<your-username>/nvim/edit/main/README.md#install">Install</a>
  <span> • </span>
        <a href="https://nvchad.com/config/Walkthrough">Docs</a>
  <p></p>
</div>

### Features (on top of [NvChad's](https://nvchad.com/#/docs/features))
* [**Conform**](https://github.com/stevearc/conform.nvim): asynchronous formatter.
* [**42norm**](https://github.com/MoulatiMehdi/42norm.nvim): 42 school norminette diagnostics for C/C++.
* [**Nvim-treesitter**](https://github.com/nvim-treesitter/nvim-treesitter): better syntax highlighting.
* [**Better-escape**](): quickly escape insert mode using ``jk``.
* [**Lspconfig**](https://github.com/neovim/nvim-lspconfig): language server configuration.
* [**NvChad UI**](https://github.com/NvChad/ui): disabled conflicting ``nvzone/menu`` plugin.

### Screenshots
<img width="1920" height="1080" alt="screenshot_2026-09-29-2313" src="https://github.com/user-attachments/assets/5ca19bea-a7ee-4478-8784-86b2d68bbc31" />
<img width="1920" height="1080" alt="screenshot_2026-09-29-2308" src="https://github.com/user-attachments/assets/eb860c07-ea35-4774-ad23-2d08277e33a7" />
<img width="1920" height="1080" alt="screenshot_2026-09-29-2305" src="https://github.com/user-attachments/assets/248a9d92-ec38-450a-b3ac-69499c27f720" />


### Install
Remove or backup ``~/.local/share/nvim``. This folder contains swap for open files, the [ShaDa](https://neovim.io/doc/user/starting.html#shada) (Shared Data) file, and the site directory for plugins from previous configurations.

Then clone this repo: ``git clone git@github.com:<your-username>/nvim.git ~/.config/nvim --depth 1 && nvim``

Run ``:MasonInstallAll`` after plugins have finished downloading to install additional packages (LSP / DAP servers, linters and formatters).
