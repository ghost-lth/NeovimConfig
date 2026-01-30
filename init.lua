-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

require("config.lazy")
vim.o.backup = false
vim.o.writebackup = false
vim.o.swapfile = false
vim.o.number = true
vim.opt.shadafile = "NONE"
vim.lsp.set_log_level('ERROR')
vim.opt.lazyredraw = true
vim.opt.smoothscroll = false
vim.opt.synmaxcol = 200
