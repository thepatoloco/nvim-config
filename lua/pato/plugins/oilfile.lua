vim.pack.add({
        'https://github.com/stevearc/oil.nvim',
        -- dependencies
        "https://github.com/nvim-tree/nvim-web-devicons",
})
require("oil").setup({
        default_file_explorer = true,
        columns = {
                "icon",
        },
        show_hidden = true,
})
-- Oil keymaps
vim.keymap.set('n', '<leader>oo', '<cmd>Oil --float .<cr>', { desc = 'Open Oil in project directory.' })
vim.keymap.set('n', '<leader>oc', '<cmd>Oil --float<cr>', { desc = 'Open Oil in current directory.' })
