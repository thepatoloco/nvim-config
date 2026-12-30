-- Get lsp configs
vim.lsp.config['gopls'] = require('lsp.gopls')
vim.lsp.config['vtsls'] = require('lsp.vtsls')
vim.lsp.config['basedpyright'] = require('lsp.basedpyright')
vim.lsp.config['ruff'] = require('lsp.ruff')
-- Enable lsp
vim.lsp.enable({ 'gopls', 'vtsls', 'basedpyright', 'ruff' })
