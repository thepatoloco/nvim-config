-- run client's cleanup code action
local clientActions = {
    ruff = { 'source.fixAll' },
    gopls = { 'source.organizeImports' },
}
vim.keymap.set('n', '<leader>ll', function()
    local bufnr = vim.api.nvim_get_current_buf()
    local clients = vim.lsp.get_clients({ bufnr = bufnr })
    if #clients == 0 then
        print('No clients attached to buffer')
        return
    end
    -- format
    vim.lsp.buf.format({
        bufnr = bufnr,
        filter = function(c)
            return c:supports_method('textDocument/formatting', bufnr)
        end,
        async = true,
    })
    -- custom client action
    for _, cli in ipairs(clients) do
        local act = clientActions[cli.name]
        if act then
            vim.lsp.buf.code_action({
                bufnr = bufnr,
                id = cli.id,
                context = { only = act },
                apply = true,
            })
        end
    end
end, { desc = 'LSP format and clean current buffer' })
-- see LSP line error message
vim.keymap.set('n', '<C-p>', vim.diagnostic.open_float, { desc = 'See line error message' })
