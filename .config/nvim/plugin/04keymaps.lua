-- General mappings carried over from .vimrc

local map = vim.keymap.set

-- move by visual line on wrapped lines
map("n", "j", "gj")
map("n", "k", "gk")
map({ "n", "v" }, "<Down>", "gj")
map({ "n", "v" }, "<Up>", "gk")
map("i", "<Down>", "<C-o>gj")
map("i", "<Up>", "<C-o>gk")

-- split windows: <C-h/j/k/l> to move, <S-Tab> to cycle
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<S-Tab>", "<C-w>w")
-- <Esc> in normal mode clears the search highlight (was <C-l>)
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- buffers
map("n", "<M-n>", "<cmd>bnext!<CR>", { desc = "next buffer" })
map("n", "<F4>", ":buffers<CR>:buffer<Space>", { desc = "choose buffer" })

-- jk leaves insert mode
map("i", "jk", "<Esc>")
-- select last inserted text
map("n", "gV", "`[v`]")
-- Q reformats the paragraph / selection
map("n", "Q", "gqap")
map("v", "Q", "gq")

-- Mac: Cmd-u / Cmd-d scroll (Neovide, VimR)
map({ "n", "v" }, "<D-u>", "<C-u>")
map({ "n", "v" }, "<D-d>", "<C-d>")

-- comment rulers
vim.cmd([[
iabbrev mcl %--------------------------------------
iabbrev fcl !--------------------------------------
]])
