-- _strip-comments.lua
-- Removes <!-- notes --> from the published pages, so notes in the
-- .qmd files stay private to you. (They are still in the files on GitHub.)
local function is_comment(el)
  return el.format:match("html") and el.text:match("^%s*<!%-%-") and el.text:match("%-%->%s*$")
end

function RawBlock(el)
  if is_comment(el) then return {} end
end

function RawInline(el)
  if is_comment(el) then return {} end
end
