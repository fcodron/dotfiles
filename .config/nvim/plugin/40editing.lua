-- Editing plugins carried over from MacVim
--   vim-surround : cs"' ds( ysiw]  ...
--   undotree     : ,u
--   fzf          : :FZF
-- Commenting (gc, gcc) is built into Neovim.
vim.pack.add({
    "https://github.com/tpope/vim-surround",
    "https://github.com/mbbill/undotree",
    "https://github.com/junegunn/fzf",
})
vim.keymap.set("n", "<leader>u", "<cmd>UndotreeToggle<CR>", { desc = "undo tree" })
