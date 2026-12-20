-- We need to configure vimtex globals BEFORE loading the plugin
vim.g.vimtex_imaps_enabled = 0 -- disable imaps (luasnip instead)


-- compiler settings
vim.g.vimtex_compiler_silent = 1 -- i.e., don't emit compilation notifications
-- PDF and auxiliary files in build/ next to the source, as in the
-- latexmkrc of the Notes repository (keep the two in agreement)
vim.g.vimtex_compiler_latexmk = {
    out_dir = 'build',
    aux_dir = 'build',
}
-- A module (\documentclass[../standalone.tex]{subfiles}) is compiled on
-- its own, not through modules/standalone.tex
vim.g.vimtex_subfile_start_local = 1

-- Folding of sections and environments (zc, zo, za, zM, zR)
vim.g.vimtex_fold_enabled = 1
-- Table of contents (,lt) on the right
vim.g.vimtex_toc_config = { split_pos = 'vert rightbelow', split_width = 40 }
vim.g.vimtex_compiler_latexmk_engines = { 
    _ = "-lualatex"
}
-- vimtex view settings... you'll need to configure based on your pdf viewer of choice

vim.g.vimtex_view_method = 'skim' -- change this, depending on what you want to use..sumatraPDF, or skim, or zathura, or...
vim.g.vimtex_view_skim_sync = 1 
vim.g.vimtex_view_skim_activate = 1 
vim.g.vimtex_view_general_options = '-reuse-instance -forward-search @tex @line @pdf'
            
--quickfix settings
vim.g.vimtex_quickfix_open_on_warning = 0 --  don't open quickfix if there are only warnings
vim.g.vimtex_quickfix_ignore_filters = {"Underfull","Overfull", "LaTeX Warning: .\\+ float specifier changed to", "Package hyperref Warning: Token not allowed in a PDF string"}

vim.pack.add({ "https://github.com/lervag/vimtex" })
