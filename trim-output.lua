-- Drop blank lines at the start of chunk output blocks. Some print methods
-- (the anova-style table of lavTestLRT(), for one) begin with an empty
-- line, which looks fine at the console but adds to the vertical space the
-- book already puts between input and output.
-- This complements the knitr output hook in _common.R: the hook keeps the
-- freeze store clean when chunks (re-)execute, while this filter guarantees
-- trimmed output in every format even when frozen results predate the hook.
-- Only output cells are touched (Divs with class cell-output); input code
-- blocks and hand-written code blocks are left alone.

local function trim(cb)
  cb.text = cb.text:gsub("^%s*\n", "")
  return cb
end

function Div(el)
  if el.classes:includes("cell-output") then
    return el:walk({ CodeBlock = trim })
  end
end
