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
local lpsInitGroup = vim.api.nvim_create_augroup('LspInit', { clear = true })
vim.api.nvim_create_autocmd('LspAttach', {
    group = lpsInitGroup,
    callback = function(args)
        local client_id = args.data.client_id
        if not client_id then
            return
        end

        local client = vim.lsp.get_client_by_id(client_id)
        if not client then
            return
        end
        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client_id, args.buf, {
                autotrigger = true,
            })
        end
    end,
})
-- Autocommand to format file on safe
local clientActions = {
    ruff = { 'source.fixAll' },
    gopls = { 'source.organizeImports' },
}
local autoFormatGroup = vim.api.nvim_create_augroup('LspAutoFormat', { clear = true })
vim.api.nvim_create_autocmd('BufWritePre', {
    group = autoFormatGroup,
    callback = function(args)
        local clients = vim.lsp.get_clients({ bufnr = args.buf })
        if #clients == 0 then
            return
        end
        vim.lsp.buf.format({
            bufnr = args.buf,
            filter = function(c)
                return c:supports_method('textDocument/formatting', args.buf)
            end,
        })
        for _, cli in ipairs(clients) do
            local act = clientActions[cli.name]
            if act then
                vim.lsp.buf.code_action({
                    bufnr = args.buf,
                    filter = function(action, client_id)
                        return cli.id == client_id
                    end,
                    context = { only = act },
                    apply = true,
                })
            end
        end
    end,
})
