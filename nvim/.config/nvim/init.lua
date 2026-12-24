-- Enable bytecode caching for faster startup
vim.loader.enable()

-- Leader keys (must be set before plugins load)
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = false

-- Core Neovim configuration (autocmds must load before vim.pack.add)
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Plugins
require("plugins.ui")
require("plugins.telescope")
require("plugins.lsp")
require("plugins.format")
require("plugins.completion")
require("plugins.treesitter")

-- Kickstart optional plugins
require("kickstart.plugins.debug")
require("kickstart.plugins.indent_line")
require("kickstart.plugins.lint")
require("kickstart.plugins.autopairs")
require("kickstart.plugins.neo-tree")
require("kickstart.health")

-- Personal overrides (Mizuki theme, glow, etc.)
pcall(require, "custom")

-- vim: ts=2 sts=2 sw=2 et
