-- set up leader and local leader                                               
vim.g.mapleader = ","                                                           
vim.g.maplocalleader = ","           

local opt = vim.opt

-- File type plugins
vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")

-- Appearance
opt.ruler = true                                                            
vim.cmd("set cursorline")  -- highlight current line
opt.termguicolors = true

vim.cmd("nnoremap <leader>n :set number!<CR>")                                  
--vim.cmd("set relativenumber")                                                 
--vim.cmd("set wrap linebreak")                                                 
--vim.cmd("set breakindent")                                                    
--vim.cmd("set breakindentopt=shift:3,sbr")                                     
                                                                                
-- Indent options
opt.expandtab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.autoindent = true
opt.smartindent = true
vim.cmd("set backspace=indent,eol,start")                                       
                                                                                
vim.cmd("set showmatch") -- highlight othe rparenthesis

-- system and clipboard
opt.clipboard = "unnamedplus"

-- highlighting
local set_hl = vim.api.nvim_set_hl
set_hl(0, "SpellBad", { underline = true })
set_hl(0, "SpellRare", { underdashed = true })
set_hl(0, "SpellCap", { underdotted = true })

-- Search
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

vim.cmd("set hlsearch")

-- From .vimrc
opt.colorcolumn = "80"
opt.scrolloff = 1
opt.sidescrolloff = 5
opt.wildmenu = true
-- open older Latin-1 files correctly (formules.tex, trop_QE.tex...)
opt.fileencodings = "ucs-bom,utf-8,latin1"
-- reload files changed outside nvim (git, Claude...)
opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, { command = "silent! checktime" })

