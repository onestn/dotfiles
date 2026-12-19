# Dotfiles about Neovim configuration
---
> This folder include own setting files about Neovim to make PDE(Personalized Development Environment).

## Configuration of Neovim
This folder include own setting files about Neovim to make PDE(Personalized Development Environment). And you can also view on this file to my nvim file structure

### File Structure of Neovim
Structre is as follows. Plugins are managed with the built-in `vim.pack`(`:h vim.pack`): each file in `plugin/` installs and sets up one plugin, update with `:packupdate`
```
~/.config/nvim
├── after/
│   └── ftplugin/            # per-filetype options
├── lsp/                     # per-server LSP settings
├── lua/
│   ├── config/
│   │   ├── keymaps.lua      # every keymap
│   │   ├── lsp.lua
│   │   └── options.lua
│   └── util/                # helpers (LSP server list, test runner, deferred setup)
├── plugin/                  # one file per plugin: vim.pack.add() + setup
│   ├── 00-catppuccin.lua    # sourced alphabetically, so numbered files go first
│   ├── 01-libs.lua
│   └── ...
├── init.lua
└── nvim-pack-lock.json      # pinned plugin revisions
```
