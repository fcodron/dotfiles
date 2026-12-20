-- Maths symbols: ;<key>  (Latex-Suite table + vimtex extras)
-- Jump between fields with <C-j> (forward) / <C-k> (back).

-- true when vimtex says the cursor is in maths
local function math()
    return vim.api.nvim_eval("vimtex#syntax#in_mathzone()") == 1
end

-- in maths, and the word is not the end of a command (\div, \protect...)
local function math_word(line_to_cursor, trigger)
    local before = line_to_cursor:sub(1, #line_to_cursor - #trigger)
    return math() and not before:match("[\\%a]$")
end

return {
  s({trig=";6", snippetType="autosnippet", wordTrig=false}, { t("\\partial") }),
  s({trig=";8", snippetType="autosnippet", wordTrig=false}, { t("\\infty") }),
  s({trig=";@", snippetType="autosnippet", wordTrig=false}, { t("\\circ") }),
  s({trig=";0", snippetType="autosnippet", wordTrig=false}, { t("^\\circ") }),
  s({trig=";=", snippetType="autosnippet", wordTrig=false}, { t("\\equiv") }),
  s({trig=";\\", snippetType="autosnippet", wordTrig=false}, { t("\\setminus") }),
  s({trig=";.", snippetType="autosnippet", wordTrig=false}, { t("\\cdot") }),
  s({trig=";*", snippetType="autosnippet", wordTrig=false}, { t("\\times") }),
  s({trig=";&", snippetType="autosnippet", wordTrig=false}, { t("\\wedge") }),
  s({trig=";-", snippetType="autosnippet", wordTrig=false}, { t("\\bigcap") }),
  s({trig=";+", snippetType="autosnippet", wordTrig=false}, { t("\\bigcup") }),
  s({trig=";(", snippetType="autosnippet", wordTrig=false}, { t("\\subset") }),
  s({trig=";)", snippetType="autosnippet", wordTrig=false}, { t("\\supset") }),
  s({trig=";[", snippetType="autosnippet", wordTrig=false}, { t("\\subseteq") }),
  s({trig=";]", snippetType="autosnippet", wordTrig=false}, { t("\\supseteq") }),
  s({trig=";<", snippetType="autosnippet", wordTrig=false}, { t("\\le") }),
  s({trig=";>", snippetType="autosnippet", wordTrig=false}, { t("\\ge") }),
  s({trig=";,", snippetType="autosnippet", wordTrig=false}, { t("\\nonumber") }),
  s({trig=";|", snippetType="autosnippet", wordTrig=false}, { t("\\Big|") }),
  s({trig=";N", snippetType="autosnippet", wordTrig=false}, { t("\\nabla") }),
  s({trig=";A", snippetType="autosnippet", wordTrig=false}, { t("\\forall") }),
  s({trig=";E", snippetType="autosnippet", wordTrig=false}, { t("\\exists") }),
  s({trig=";H", snippetType="autosnippet", wordTrig=false}, { t("\\hbar") }),
  s({trig=";jl", snippetType="autosnippet", wordTrig=false}, { t("\\rightarrow") }),
  s({trig=";jL", snippetType="autosnippet", wordTrig=false}, { t("\\Rightarrow") }),
  s({trig=";jh", snippetType="autosnippet", wordTrig=false}, { t("\\leftarrow") }),
  s({trig=";jH", snippetType="autosnippet", wordTrig=false}, { t("\\Leftarrow") }),
  s({trig=";jk", snippetType="autosnippet", wordTrig=false}, { t("\\uparrow") }),
  s({trig=";jK", snippetType="autosnippet", wordTrig=false}, { t("\\Uparrow") }),
  s({trig=";jj", snippetType="autosnippet", wordTrig=false}, { t("\\downarrow") }),
  s({trig=";jJ", snippetType="autosnippet", wordTrig=false}, { t("\\Downarrow") }),
  s({trig=";^", snippetType="autosnippet", wordTrig=false}, { t("\\hat{"), i(1), t("}"), i(0) }),
  s({trig=";_", snippetType="autosnippet", wordTrig=false}, { t("\\bar{"), i(1), t("}"), i(0) }),
  s({trig=";~", snippetType="autosnippet", wordTrig=false}, { t("\\tilde{"), i(1), t("}"), i(0) }),
  s({trig=";;", snippetType="autosnippet", wordTrig=false}, { t("\\dot{"), i(1), t("}"), i(0) }),
  s({trig=";:", snippetType="autosnippet", wordTrig=false}, { t("\\ddot{"), i(1), t("}"), i(0) }),
  s({trig=";2", snippetType="autosnippet", wordTrig=false}, { t("\\sqrt{"), i(1), t("}"), i(0) }),
  s({trig=";B", snippetType="autosnippet", wordTrig=false}, { t("\\boldsymbol{"), i(1), t("}"), i(0) }),
  s({trig=";/", snippetType="autosnippet", wordTrig=false}, { t("\\frac{"), i(1), t("}{"), i(2), t("}"), i(0) }),
  s({trig=";%", snippetType="autosnippet", wordTrig=false}, { t("\\frac{"), i(1), t("}{"), i(2), t("}"), i(0) }),
  s({trig=";M", snippetType="autosnippet", wordTrig=false}, { t("\\sum_{"), i(1), t("}^{"), i(2), t("}"), i(0) }),
  s({trig=";I", snippetType="autosnippet", wordTrig=false}, { t("\\int_{"), i(1), t("}^{"), i(2), t("}"), i(0) }),

  -- maths-only words (from your previous snippets, notation of notes.sty)
  s({trig="div", snippetType="autosnippet", wordTrig=false, desc="divergence"}, { t("\\dvg") }, { condition = math_word }),
  s({trig="grad", snippetType="autosnippet", wordTrig=false, desc="gradient"}, { t("\\grad") }, { condition = math_word }),
  s({trig="rot", snippetType="autosnippet", wordTrig=false, desc="curl"}, { t("\\rot") }, { condition = math_word }),

  -- postfixes in maths: x vec -> \vv{x}, x unit -> \vu{x}, x hat -> \hat{x}, x bar -> \bar{x}, x df -> \d x
  postfix({trig="vec", match_pattern=[[\?%a+$]], snippetType="autosnippet"},
    { l("\\vv{" .. l.POSTFIX_MATCH .. "}") }, { condition = math }),
  postfix({trig="unit", match_pattern=[[\?%a+$]], snippetType="autosnippet"},
    { l("\\vu{" .. l.POSTFIX_MATCH .. "}") }, { condition = math }),
  postfix({trig="hat", match_pattern=[[\?%a+$]], snippetType="autosnippet"},
    { l("\\hat{" .. l.POSTFIX_MATCH .. "}") }, { condition = math }),
  postfix({trig="bar", match_pattern=[[\?%a+$]], snippetType="autosnippet"},
    { l("\\bar{" .. l.POSTFIX_MATCH .. "}") }, { condition = math }),
  postfix({trig="df", match_pattern=[[\?%a+$]], snippetType="autosnippet"},
    { l("\\d " .. l.POSTFIX_MATCH) }, { condition = math }),
}
