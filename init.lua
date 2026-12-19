print("Loading config...")

-- Require the lazy plugin manager
require("config.lazy")

vim.opt.clipboard = "unnamedplus"
vim.env.LUA = "luajit"
vim.env.LUA_VERSION = "5.1"
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.hlsearch = false

-- color scheme
-- vim.cmd.colorscheme = "catpuccin"

-- vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.wo.number = true -- enable line numbers
vim.opt.relativenumber = true -- top and bottom line numbers

-- better cli completion
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.wildignorecase = true
vim.opt.path:append("**")

-- set leader key
vim.g.mapleader = " "
