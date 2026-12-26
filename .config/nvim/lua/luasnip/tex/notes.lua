-- Environments of notes.sty (see Notes/README.md)
--   EDB defbox     EKB keybox     ERK remark     ERP rappel
--   ECA encart     EBA basic      EAV advanced
--   EXO exercice + solution       ESO solution
--   EOC ocean      EAT atmos      EDI dictionnaire
--   EFC figurecote (caption beside a small schematic)
-- In maths: "eqbox" + <F7> -> \eqbox{...}

local function box(trig, name)
    return s({trig = trig, snippetType = "autosnippet", desc = name},
        fmta("\\begin{" .. name .. "}\n\t<>\n\\end{" .. name .. "}<>", { i(1), i(0) }))
end
local function titled(trig, name)
    return s({trig = trig, snippetType = "autosnippet", desc = name},
        fmta("\\begin{" .. name .. "}[<>]\n\t<>\n\\end{" .. name .. "}<>", { i(1), i(2), i(0) }))
end

return {
    box("EDB", "defbox"),
    titled("EKB", "keybox"),
    titled("ERK", "remark"),
    titled("ERP", "rappel"),
    titled("ECA", "encart"),
    box("EBA", "basic"),
    box("EAV", "advanced"),
    s({trig = "EXO", snippetType = "autosnippet", desc = "exercice + solution"},
        fmta([[
\begin{exercice}[<>]
	<>
\end{exercice}
\begin{solution}
	<>
\end{solution}<>]], { i(1), i(2), i(3), i(0) })),
    box("ESO", "solution"),
    box("EOC", "ocean"),
    box("EAT", "atmos"),
    s({trig = "EDI", snippetType = "autosnippet", desc = "dictionnaire"},
        fmta([[
\begin{dictionnaire}
\begin{ocean}
	Océan : <>
\end{ocean}
\begin{atmos}
	Atmosphère : <>
\end{atmos}
\end{dictionnaire}<>]], { i(1), i(2), i(0) })),
    s({trig = "EFC", snippetType = "autosnippet", desc = "figurecote"},
        fmta([[
\begin{figurecote}{<>}[fig:<>]
	\includegraphics{<>}
\end{figurecote}<>]], { i(1), i(2), i(3), i(0) })),
    s({trig = "eqbox", desc = "framed equation"}, { t("\\eqbox{"), i(1), t("}"), i(0) }),
}
