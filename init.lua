vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require('pato.options')
require('pato.keymaps')
require('pato.autocmds')

require('pato.plugins.colorscheme')
require('pato.plugins.oilfile')
require('pato.plugins.telescope')
require('pato.plugins.treesitter')

require('lsp.lsp')
require('lsp.autocmds')
require('lsp.keymaps')
