--[[
Public lab manual
=================

Turns the master Word document of the lab manual into the public version shown on the website.

  Master document : _private/lab-manual.docx   (never committed: _private/ is in .gitignore)
  Public copy     : _lab-manual-public.md      (generated; committed, so everyone can render the site;
                                                the _ stops Quarto publishing it as a page of its own)

What is removed from the public version:
  * Any heading whose text is just "Internal" or "Internal:" (any level), and everything under it,
    up to the next heading of the same or a higher level.
  * Paragraphs starting with "[Internal]".
  * The note explaining the two versions (any paragraph mentioning 'Internal' headings), wherever it is.
What is tidied:
  * Headings whose text is just "Public" or "Public:" are dropped (their content is kept).
  * All headings move down one level, so the document's Heading 1 sits under the page title.

If the master document isn't there (e.g. a collaborator rendering the site), the last generated
public copy is used instead, so the website never loses the manual.
]]

local function project_path(rel)
  local dir = (quarto.project and quarto.project.directory) or "."
  return pandoc.path.join({ dir, rel })
end

local MASTER = project_path("_private/lab-manual.docx")
local PUBLIC_COPY = project_path("_lab-manual-public.md")

local function read_file(path, mode)
  local f = io.open(path, mode or "r")
  if not f then return nil end
  local content = f:read("a")
  f:close()
  return content
end

local function label(el)
  -- "Internal:" -> "internal"
  return pandoc.utils.stringify(el):lower():gsub("[%s:]", "")
end

local function public_blocks(doc)
  local out = pandoc.Blocks({})
  local skip_level = nil        -- inside an Internal section of this heading level
  local seen_heading = false

  for _, block in ipairs(doc.blocks) do
    if block.t == "Header" then
      if skip_level and block.level <= skip_level then
        skip_level = nil
      end
      seen_heading = true
      local name = label(block)
      if name == "internal" then
        skip_level = block.level
      elseif name == "public" then
        -- drop the label, keep what follows
      elseif not skip_level then
        block.level = block.level + 1
        out:insert(block)
      end
    elseif not skip_level then
      local text = pandoc.utils.stringify(block)
      local lower = text:lower()
      local internal_note = text:match("^%s*%[Internal%]")
        or lower:find("internal\u{2019} headings", 1, true)   -- the note explaining the two versions,
        or lower:find("internal' headings", 1, true)           -- wherever it appears
        or lower:find("internal\" headings", 1, true)
        or lower:find("internal headings", 1, true)
      if not internal_note then
        out:insert(block)
      end
    end
  end
  return out
end

return {
  ["public-manual"] = function(args, kwargs, meta)
    local docx = read_file(MASTER, "rb")
    if docx then
      local doc = pandoc.read(docx, "docx")
      local blocks = public_blocks(doc)
      -- Save the public copy so the site can be rendered without the master document
      local f = io.open(PUBLIC_COPY, "w")
      if f then
        f:write("<!-- Generated from _private/lab-manual.docx. Do not edit: edit the Word document instead. -->\n\n")
        f:write(pandoc.write(pandoc.Pandoc(blocks), "markdown"))
        f:close()
      end
      return blocks
    end

    local cached = read_file(PUBLIC_COPY)
    if cached then
      return pandoc.read(cached, "markdown").blocks
    end

    return pandoc.Blocks({ pandoc.Para({ pandoc.Str("The lab manual will be published here soon.") }) })
  end
}
