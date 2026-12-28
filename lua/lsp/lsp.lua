-- Get lsp configs
vim.lsp.config['gopls'] = require('lsp.gopls')
vim.lsp.config['vtsls'] = require('lsp.vtsls')
vim.lsp.config['basedpyright'] = require('lsp.basedpyright')
vim.lsp.config['ruff'] = require('lsp.ruff')
-- Enable lsp
vim.lsp.enable({ 'gopls', 'vtsls', 'basedpyright', 'ruff' })
-- Autocommand to enable autocomplete in each lsp
vim.opt.completeopt = 'menu,menuone,noselect'
vim.o.autocomplete = true
local autocompleteGroup = vim.api.nvim_create_augroup('LspCompletion', { clear = true })
vim.api.nvim_create_autocmd('LspAttach', {
        group = autocompleteGroup,
        callback = function(args)
                local client_id = args.data.client_id
                if not client_id then
                        return
                end

                local client = vim.lsp.get_client_by_id(client_id)
                if client and client:supports_method('textDocument/completion') then
                        vim.lsp.completion.enable(true, client_id, args.buf, {
                                autotrigger = true,
                        })
                end
        end,
})
