-- Commands expanded with <F7> after the name (Latex-Suite habit):
--   frac<F7> -> \frac{.}{.}     vv<F7> -> \vv*{.}{.}
-- Any other word: <F7> turns it into \word{} (vimtex).
-- Your Latex-Suite macros: qq dp dt dz dm tt

local function cmd(trig, desc, nodes)
    return s({trig = trig, desc = desc}, nodes)
end

return {
    cmd("frac",  "fraction",           { t("\\frac{"), i(1), t("}{"), i(2), t("}"), i(0) }),
    cmd("tfrac", "text fraction",      { t("\\tfrac{"), i(1), t("}{"), i(2), t("}"), i(0) }),
    cmd("vv",    "vector with index",  { t("\\vv*{"), i(1), t("}{"), i(2), t("}"), i(0) }),
    cmd("qq",    "siunitx quantity",   { t("\\qty{"), i(1), t("}{"), i(2), t("}"), i(0) }),
    cmd("dp",    "partial derivative", { t("\\frac{\\partial "), i(1), t("}{\\partial "), i(2), t("}"), i(0) }),
    cmd("dt",    "d/dt",               { t("\\frac{\\d "), i(1), t("}{\\d t}"), i(0) }),
    cmd("dz",    "d/dz",               { t("\\frac{\\d "), i(1), t("}{\\d z}"), i(0) }),
    cmd("dm",    "material derivative",{ t("\\frac{\\D "), i(1), t("}{\\D t}"), i(0) }),
    cmd("tt",    "roman subscript",    { t("_\\text{"), i(1), t("}"), i(0) }),
    cmd("ref",   "reference",          { t("\\ref{"), i(1), t("}"), i(0) }),
    cmd("eqref", "equation reference", { t("\\eqref{"), i(1), t("}"), i(0) }),
    cmd("sub",   "subfile",            { t("\\subfile{"), i(1), t("}"), i(0) }),
}
