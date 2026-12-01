-- table-tweaks.lua
--
-- Two small table conveniences for the book.
--
-- 1. A `<br>` written inside a pipe-table cell (or anywhere else) becomes a
--    real line break in every output format. Pandoc keeps `<br>` as raw
--    HTML, which the PDF silently drops; a LineBreak element renders as
--    `\newline` inside a LaTeX table cell and as `<br />` in HTML.
--
-- 2. A table wrapped in a fenced div with class `tbl-hang`
--    (`::: {.tbl-hang}` ... `:::`) gets a hanging indent in every cell
--    (continuation lines indented, so each row starts at the left edge)
--    and a little extra space above each row. In the PDF this is done
--    with a LaTeX group around the table; in HTML the class is styled
--    in custom.css.

local function is_br(el)
  return el.format:match("^html") and el.text:match("^<br%s*/?>$")
end

function RawInline(el)
  if is_br(el) then
    return pandoc.LineBreak()
  end
end

function Div(el)
  if not el.classes:includes("tbl-hang") then
    return nil
  end
  if FORMAT:match("latex") then
    local open = pandoc.RawBlock("latex",
      "\\begingroup\n" ..
      "\\setlength{\\extrarowheight}{4pt}\n" ..
      "\\let\\lavOrigRaggedright\\raggedright\n" ..
      "\\renewcommand{\\raggedright}{\\lavOrigRaggedright" ..
      "\\hangindent=1.2em\\hangafter=1\\relax}\n")
    local close = pandoc.RawBlock("latex", "\\endgroup\n")
    el.content:insert(1, open)
    el.content:insert(close)
  end
  return el
end
