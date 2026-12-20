-- Latex-Suite short forms (typed anywhere), with your own overrides:
--   __ -> _\text{}   ** -> ^{}   ^^ -> ^{}   || -> \left\| \right\|
--   (( [[ {{ -> \left( \right) ...     () [] {} $$ -> pair, cursor inside
--   == -> &=    ~~ -> &\approx    =~ -> \approx    :: -> \dots
local function pair(trig, a, b)
    return s({trig = trig, snippetType = "autosnippet", wordTrig = false},
        { t(a), i(1), t(b), i(0) })
end
local function word(trig, text)
    return s({trig = trig, snippetType = "autosnippet", wordTrig = false}, { t(text) })
end

return {
    pair("__", "_\\text{", "}"),
    pair("**", "^{", "}"),
    pair("^^", "^{", "}"),
    pair("||", "\\left\\| ", " \\right\\|"),
    pair("((", "\\left( ", " \\right)"),
    pair("[[", "\\left[ ", " \\right]"),
    pair("{{", "\\left\\{ ", " \\right\\}"),
    pair("()", "(", ")"),
    pair("[]", "[", "]"),
    pair("{}", "{", "}"),
    pair("$$", "$", "$"),
    word("==", "&= "),
    word("~~", "&\\approx "),
    word("=~", "\\approx"),
    word("::", "\\dots"),
    -- typo fix kept from your settings: \tau + h -> \theta
    word("\\tauh", "\\theta "),
    word("\\Tauh", "\\Theta "),
}
