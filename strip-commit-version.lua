-- Strip the commit number from lavaan version strings in chunk output,
-- e.g. "lavaan 0.7-2.3198 ended normally"  -> "lavaan 0.7-2 ended normally"
--      "This is lavaan 0.7-2.3198 -- ..."  -> "This is lavaan 0.7-2 -- ..."
-- This complements the knitr hook in _common.R: the hook keeps the freeze
-- store clean when chunks (re-)execute, while this filter guarantees clean
-- output in every format even when frozen results predate the hook.
-- The pattern is anchored on "lavaan " so that number ranges such as
-- "0.7-2.3" in ordinary output are never touched.

local function strip(text)
  return text:gsub("(lavaan (%d+%.%d+%-%d+))%.%d+", "%1")
end

function CodeBlock(el)
  el.text = strip(el.text)
  return el
end

function Code(el)
  el.text = strip(el.text)
  return el
end
