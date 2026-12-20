local patoGroup = vim.api.nvim_create_augroup("PatoGroup", { clear = true })

-- Adjusts scrolloff value to the current window size when it changes
local function adjust_scrolloff()
        local window_height = vim.api.nvim_win_get_height(0)
        if window_height > 20 then
                vim.opt_local.scrolloff = 8
        else
                vim.opt_local.scrolloff = 4
        end
end
vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "WinResized" , "BufEnter"}, {
        group = patoGroup,
        desc = "Adjust scrolloff to window size",
        callback = adjust_scrolloff
})
