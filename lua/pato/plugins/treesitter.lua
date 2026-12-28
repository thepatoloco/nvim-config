-- Autocomand for building the treesitter
vim.api.nvim_create_autocmd('PackChanged', {
        callback = function(ev)
                local name, kind = ev.data.spec.name, ev.data.kind
                if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
                        vim.cmd('TSUpdate')
                end
        end
})
vim.pack.add({
        { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main'}
})
require('nvim-treesitter').install({ 'go', 'python', 'typescript', 'tsx', 'javascript', 'json', 'bash' })
