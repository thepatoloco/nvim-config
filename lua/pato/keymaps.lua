vim.keymap.set('n', '<Esc>', '<cmd>noh<cr>', { desc = 'Clear search highlights' }) -- it cleans search highlights with esc
-- move between splits easily
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Go to left split' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Go to down split' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Go to up split' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Go to right split' })
