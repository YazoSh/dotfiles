vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

vim.opt.tabstop = 4 -- Number of visual spaces per TAB
vim.opt.softtabstop = 4 -- Number of spaces in tab when editing
vim.opt.shiftwidth = 4 -- Number of spaces to use for autoindent
vim.opt.expandtab = true -- Convert tabs to spaces

vim.opt.number = true -- Shows absolute line number on the current line
vim.opt.relativenumber = true -- Shows relative line numbers on all other lines
vim.opt.numberwidth = 4
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.o.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
