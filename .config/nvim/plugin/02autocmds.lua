local autogroup = vim.api.nvim_create_augroup
local autocmd=vim.api.nvim_create_autocmd

local sussmanGroup = autogroup('DMS',{})
local vimtexGroup = vim.api.nvim_create_augroup("vimtex_events", {})
local yankGroup = autogroup('HighlightYank', {})

-- resize splits if the window itself is resized
autocmd('VimResized',{
        group=sussmanGroup,
        callback = function()
            local currentTab=vim.fn.tabpagenr()
            vim.cmd("tabdo wincmd =")
            vim.cmd("tabnext " .. currentTab)
        end
})

--briefly highlight text that gets yanked
autocmd('TextYankPost',{
        group=yankGroup,
        pattern = '*',
        callback = function()
            vim.highlight.on_yank({
                higroup = 'IncSearch',
                timeout=140,
                })
            end,
})
