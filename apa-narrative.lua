-- APA style: in a narrative citation ("Wu and Kwok (2012) compared ..."),
-- the last author is joined by "and"; the ampersand is only used inside
-- parentheses and in the reference list. CSL cannot tell the two forms
-- apart and writes "&" everywhere. This filter therefore runs citeproc
-- itself (`citeproc: false` in _quarto.yml switches off the automatic
-- run, which would come after all filters) and then replaces the
-- ampersand in the author part of author-in-text citations.
local function fix_cite(el)
  local narrative = false
  for _, c in ipairs(el.citations) do
    if c.mode == "AuthorInText" then
      narrative = true
    end
  end
  if not narrative then
    return nil
  end
  -- only the part in front of the first opening parenthesis is narrative
  local depth = 0
  local function fix(inlines)
    for i, x in ipairs(inlines) do
      if x.t == "Str" then
        if x.text:find("%(") then depth = depth + 1 end
        if depth == 0 and x.text == "&" then
          inlines[i] = pandoc.Str("and")
        end
      elseif x.content and type(x.content) == "table" and x.t ~= "Note" then
        fix(x.content)
      end
    end
  end
  fix(el.content)
  return el
end

function Pandoc(doc)
  doc = pandoc.utils.citeproc(doc)
  return doc:walk({ Cite = fix_cite })
end
