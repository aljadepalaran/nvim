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

-- enable solargraph
vim.lsp.config("solargraph", {
  cmd = { "solargraph", "stdio" },
  filetypes = { "ruby" },
  root_markers = { "Gemfile", ".git" },
  settings = {
    solargraph = {
      diagnostics = true,
      formatting = true,
      completion = true,
    },
  },
})
vim.lsp.config("ruby-lsp", {
  cmd = { "ruby-lsp" },
  filetypes = { "ruby" },
  root_markers = { "Gemfile", ".git" },
  init_options = {
    formatter = "auto",
  },

  settings = {
    rubyLsp = {
      enableExperimentalFeatures = true,
    },
  },
})
vim.lsp.config("sorbet", {
  cmd = { 'srb', 'tc', '--lsp' },
  filetypes = { 'ruby' },
  root_markers = { 'Gemfile', '.git' },
})
vim.lsp.enable('solargraph')
vim.lsp.enable('ruby-lsp')
