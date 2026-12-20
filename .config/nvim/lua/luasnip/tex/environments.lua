-- Environments, sections and fonts: Latex-Suite three-letter triggers
-- (EEQ, EFI, SSE, FEM...), expanded as soon as they are typed.
-- Jump between fields with <C-j> / <C-k>.

-- plain environment: \begin{name} ... \end{name}
local function env(trig, name)
    return s({trig = trig, snippetType = "autosnippet", desc = name},
        fmta("\\begin{" .. name .. "}\n\t<>\n\\end{" .. name .. "}<>", { i(1), i(0) }))
end
-- list environment with a first \item
local function list(trig, name)
    return s({trig = trig, snippetType = "autosnippet", desc = name},
        fmta("\\begin{" .. name .. "}\n\t\\item <>\n\\end{" .. name .. "}<>", { i(1), i(0) }))
end
-- sectioning command
local function sec(trig, cmd)
    return s({trig = trig, snippetType = "autosnippet", desc = cmd},
        fmta("\\" .. cmd .. "{<>}\n<>", { i(1), i(0) }))
end
-- font command
local function font(trig, cmd)
    return s({trig = trig, snippetType = "autosnippet", desc = cmd},
        { t("\\" .. cmd .. "{"), i(1), t("}"), i(0) })
end

return {
    -- Maths
    s({trig = "EEQ", snippetType = "autosnippet", desc = "equation"},
        fmta("\\begin{equation}\n\t<>\n\t\\label{eq:<>}\n\\end{equation}<>", { i(1), i(2), i(0) })),
    env("EES", "equation*"),
    s({trig = "EAL", snippetType = "autosnippet", desc = "align"},
        fmta("\\begin{align}\n\t<> &= <>\n\\end{align}<>", { i(1), i(2), i(0) })),
    s({trig = "EAS", snippetType = "autosnippet", desc = "align*"},
        fmta("\\begin{align*}\n\t<> &= <>\n\\end{align*}<>", { i(1), i(2), i(0) })),
    env("EAD", "aligned"),
    s({trig = "EAR", snippetType = "autosnippet", desc = "array"},
        fmta("\\begin{array}{<>}\n\t<>\n\\end{array}<>", { i(1), i(2), i(0) })),
    env("EDM", "displaymath"),
    env("EMA", "math"),
    env("ESE", "subequations"),

    -- Lists
    list("EIT", "itemize"),
    list("EEN", "enumerate"),
    s({trig = "EDE", snippetType = "autosnippet", desc = "description"},
        fmta("\\begin{description}\n\t\\item[<>] <>\n\\end{description}<>", { i(1), i(2), i(0) })),

    -- Floats and tables
    s({trig = "EFI", snippetType = "autosnippet", desc = "figure"},
        fmta([[
\begin{figure}[<>]
	\centering
	\includegraphics[width=<>]{<>}
	\caption{<>}
	\label{fig:<>}
\end{figure}<>]], { i(1, "htbp"), i(2, "\\figw"), i(3), i(4), i(5), i(0) })),
    s({trig = "ETE", snippetType = "autosnippet", desc = "table"},
        fmta([[
\begin{table}[<>]
	\centering
	\caption{<>}
	\label{tab:<>}
	\begin{tabular}{<>}
		\toprule
		<>
		\bottomrule
	\end{tabular}
\end{table}<>]], { i(1, "htbp"), i(2), i(3), i(4), i(5), i(0) })),
    s({trig = "ETR", snippetType = "autosnippet", desc = "tabular"},
        fmta("\\begin{tabular}{<>}\n\t<>\n\\end{tabular}<>", { i(1), i(2), i(0) })),
    env("ETG", "tabbing"),
    s({trig = "EMP", snippetType = "autosnippet", desc = "minipage"},
        fmta("\\begin{minipage}{<>}\n\t<>\n\\end{minipage}<>", { i(1, "0.45\\textwidth"), i(2), i(0) })),

    -- Structure
    env("ECE", "center"),
    env("EFL", "flushleft"),
    env("EFR", "flushright"),
    env("EQE", "quote"),
    env("EQN", "quotation"),
    env("EVM", "verbatim"),
    env("EVE", "verse"),
    env("EAB", "abstract"),
    env("EAP", "appendix"),
    env("EDO", "document"),
    env("ETP", "titlepage"),

    -- Sections
    sec("SPA", "part"),
    sec("SCH", "chapter"),
    sec("SSE", "section"),
    sec("SSS", "subsection"),
    sec("SS2", "subsubsection"),
    sec("SPG", "paragraph"),
    sec("SSP", "subparagraph"),

    -- Fonts
    font("FEM", "emph"),
    font("FBF", "textbf"),
    font("FMD", "textmd"),
    font("FIT", "textit"),
    font("FSL", "textsl"),
    font("FSC", "textsc"),
    font("FUP", "textup"),
    font("FTT", "texttt"),
    font("FSF", "textsf"),
    font("FRM", "textrm"),
}
