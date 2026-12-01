-- pkg-names.lua: typeset software/package names in a distinct style.
-- Styles bare occurrences in prose (not in code, not in headers, not in
-- link text/URLs). PDF: \pkg{...} (defined in the preamble, -> \textsf).
-- HTML: <span class="pkg">...</span> (styled in custom.css: muted colour, normal weight).

local names = {
  ["GPArotation"] = true, ["lavaan.mi"] = true, ["semTools"] = true,
  ["lavaanC"] = true, ["metaSEM"] = true, ["blavaan"] = true,
  ["modsem"] = true, ["LISREL"] = true, ["Mplus"] = true,
  ["psych"] = true, ["lavaan"] = true, ["lme4"] = true, ["EQS"] = true,
}

-- literal punctuation tokens (multi-byte aware) that may surround a name
local openers = { "(", "[", "{", "'", '"', "\u{201C}", "\u{2018}" }
local closers = { ")", "]", "}", "'", '"', "\u{201D}", "\u{2019}",
                  ".", ",", ";", ":", "!", "?" }

local function strip(s)
  local pre, post = "", ""
  local changed = true
  while changed do
    changed = false
    for _, p in ipairs(openers) do
      if s:sub(1, #p) == p then
        pre = pre .. p; s = s:sub(#p + 1); changed = true
      end
    end
  end
  changed = true
  while changed do
    changed = false
    for _, p in ipairs(closers) do
      if #s >= #p and s:sub(-#p) == p then
        post = p .. post; s = s:sub(1, #s - #p); changed = true
      end
    end
  end
  return pre, s, post
end

local function styled(name)
  if FORMAT:match("latex") then
    return {
      pandoc.RawInline("latex", "\\pkg{"),
      pandoc.Str(name),
      pandoc.RawInline("latex", "}"),
    }
  else
    return { pandoc.Span({ pandoc.Str(name) }, { class = "pkg" }) }
  end
end

local function handle_str(el)
  local pre, core, post = strip(el.text)
  local name, suffix = core, ""
  if not names[name] then
    -- possessive: lavaan's / lavaan\u{2019}s
    local base = core:match("^(.-)'s$") or core:match("^(.-)\u{2019}s$")
    if base and names[base] then
      name = base
      suffix = core:sub(#base + 1)
    else
      return nil
    end
  end
  local out = {}
  if pre ~= "" then table.insert(out, pandoc.Str(pre)) end
  for _, x in ipairs(styled(name)) do table.insert(out, x) end
  if suffix ~= "" or post ~= "" then
    table.insert(out, pandoc.Str(suffix .. post))
  end
  return out, false  -- do not descend into the replacement (endless loop)
end

return {
  {
    traverse = "topdown",
    Header = function(h) return h, false end,  -- keep PDF bookmarks clean
    Link = function(l) return l, false end,    -- leave link text/URLs alone
    Str = handle_str,
  },
}
