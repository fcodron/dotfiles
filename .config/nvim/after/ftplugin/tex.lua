-- LaTeX settings and Latex-Suite habits, for .tex buffers only.
-- Loaded after vimtex, so these mappings win over vimtex's defaults.

local ls = require("luasnip")
local opt = vim.opt_local
local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = true, silent = true, desc = desc })
end

-- ---------- Options (from Latex-Suite ftplugin/tex.vim) ----------
opt.shiftwidth = 2
opt.softtabstop = 2
opt.textwidth = 78
opt.formatoptions = "tcq"
opt.iskeyword:append(":")      -- \ref{fig:<C-n> cycles through figure labels
opt.spelllang = "fr"

-- ---------- French keyboard ----------
map("i", "ù", "\\", "backslash")
map("i", "º", "ù", "ù")

-- ---------- <F7>: command expansion ----------
-- frac<F7>, vv<F7>, dp<F7>... expand a snippet (lua/luasnip/tex/commands.lua);
-- any other word becomes \word{}; in visual mode, wraps the
-- selection in a command.
map("i", "<F7>", function()
    if ls.expandable() then
        ls.expand()
        return
    end
    -- word before the cursor -> \word{|}  (Latex-Suite fallback)
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local before = vim.api.nvim_get_current_line():sub(1, col)
    local word = before:match("\\?(%a+)$")
    if not word then return end
    local start = col - #before:match("\\?%a+$")
    vim.api.nvim_buf_set_text(0, row - 1, start, row - 1, col, {})
    ls.snip_expand(ls.snippet("", { ls.text_node("\\" .. word .. "{"),
        ls.insert_node(1), ls.text_node("}"), ls.insert_node(0) }))
end, "expand command")
map("x", "<F7>", "<Plug>(vimtex-cmd-create)", "wrap selection in command")

-- ---------- <C-l>: \left \right, or \label ----------
-- After ( [ { \{ | <   ->  \left( | \right)
-- Elsewhere            ->  \label{<prefix>|}  (eq:, fig:, tab: from the environment)
local delims = {
    ["\\{"] = { "\\{", "\\}" },
    ["("] = { "(", ")" },
    ["["] = { "[", "]" },
    ["{"] = { "\\{", "\\}" },
    ["|"] = { "|", "|" },
    ["<"] = { "\\langle", "\\rangle" },
}
local label_prefix = {
    equation = "eq:", align = "eq:", gather = "eq:", multline = "eq:",
    subequations = "eq:", figure = "fig:", table = "tab:",
}
map("i", "<C-l>", function()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local before = vim.api.nvim_get_current_line():sub(1, col)
    for _, open in ipairs({ "\\{", "(", "[", "{", "|", "<" }) do
        if before:sub(-#open) == open then
            local d = delims[open]
            vim.api.nvim_buf_set_text(0, row - 1, col - #open, row - 1, col, {})
            ls.snip_expand(ls.snippet("", {
                ls.text_node("\\left" .. d[1] .. " "), ls.insert_node(1),
                ls.text_node(" \\right" .. d[2]), ls.insert_node(0) }))
            return
        end
    end
    local prefix = ""
    local ok, env = pcall(vim.fn["vimtex#env#get_inner"])
    if ok and type(env) == "table" and env.name then
        prefix = label_prefix[env.name:gsub("%*$", "")] or ""
    end
    ls.snip_expand(ls.snippet("", {
        ls.text_node("\\label{" .. prefix), ls.insert_node(1),
        ls.text_node("}"), ls.insert_node(0) }))
end, "\\left\\right or \\label")

-- ---------- items and references ----------
-- <C-i> is the same key as <Tab> in a terminal, so \item is on <F6>
-- (as in your Latex-Suite settings) and <M-i>
map("i", "<F6>", "\\item ", "\\item")
map("i", "<M-i>", "<CR>\\item ", "new \\item line")
map("i", "<M-r>", function()
    ls.snip_expand(ls.snippet("", { ls.text_node("\\ref{"), ls.insert_node(1),
        ls.text_node("}"), ls.insert_node(0) }))
end, "\\ref{}")
-- ,; also jumps to the next field (Latex-Suite IMAP_JumpForward)
map({ "i", "s" }, ",;", function() ls.jump(1) end, "next snippet field")

-- ---------- visual mode: enclose the selection (Latex-Suite ; maps) ----------
map("x", ";(", [[c\left( <C-r>" \right)<Esc>]], "enclose in \\left( \\right)")
map("x", ";[", [[c\left[ <C-r>" \right]<Esc>]], "enclose in \\left[ \\right]")
map("x", ";{", [[c\left\{ <C-r>" \right\}<Esc>]], "enclose in \\left\\{ \\right\\}")
map("x", ";$", [[c$<C-r>"$<Esc>]], "enclose in $ $")
map("x", ";em", [[c\emph{<C-r>"}<Esc>]], "\\emph")
map("x", ";bf", [[c\textbf{<C-r>"}<Esc>]], "\\textbf")
map("x", ";it", [[c\textit{<C-r>"}<Esc>]], "\\textit")
map("x", ";vv", [[c\vv{<C-r>"}<Esc>]], "\\vv")
