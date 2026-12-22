vim.pack.add({
        'https://github.com/stevearc/oil.nvim',
        -- dependencies
        "https://github.com/nvim-tree/nvim-web-devicons",
})
require("oil").setup({
        default_file_explorer = true,
        delete_to_trash = true,
        columns = {
                "icon",
        },
        view_options = {
                show_hidden = true,
                natural_order = true,
                is_always_hidden = function(name, _)
                        return name == '..' or name == '.git' or name == '.claude'
                end
        },
})
-- Oil keymaps
vim.keymap.set('n', '<leader>oo', '<cmd>Oil --float .<cr>', { desc = 'Open Oil in project directory.' })
vim.keymap.set('n', '<leader>oc', '<cmd>Oil --float<cr>', { desc = 'Open Oil in current directory.' })
