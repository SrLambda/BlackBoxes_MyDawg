local luasnip = require("luasnip")
local menu = require("blackboxdawg.menu")

local catalog_path = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h") .. "/catalog/"

local function line_list(value)
  if not vim.islist(value) then return false end
  for _, line in ipairs(value) do
    if type(line) ~= "string" or line:find("[\r\n%z]") then return false end
  end
  return true
end

local function is_block(value)
  return vim.islist(value) or value.body ~= nil or value.insertions ~= nil
end

-- LuaSnip treats malformed ${...} as literal text, so check the catalog syntax first.
local function valid_placeholders(body)
  local depth, i = 0, 1
  while i <= #body do
    local char = body:sub(i, i)
    local next_char = body:sub(i + 1, i + 1)
    if char == "\\" and (next_char == "\\" or next_char == "$" or next_char == "}") then
      i = i + 2
    elseif char == "$" and next_char == "{" then
      local last = body:match("^%d+()", i + 2)
      if not last then return false end
      local delimiter = body:sub(last, last)
      if delimiter == ":" then
        depth = depth + 1
      elseif delimiter ~= "}" then
        return false
      end
      i = last + 1
    else
      if char == "}" and depth > 0 then depth = depth - 1 end
      i = i + 1
    end
  end
  return depth == 0
end

local function validate_catalog(category, path)
  for key, value in pairs(category) do
    local location = path .. "/" .. key
    local function invalid(field)
      error("invalid " .. field .. " at " .. location, 0)
    end
    if key == "_description" then
      if type(value) ~= "string" then invalid("category description") end
    elseif type(value) ~= "table" then
      invalid("entry")
    elseif is_block(value) then
      local body = value.body or value
      if not line_list(body) then invalid("body (expected a list of lines)") end
      if not valid_placeholders(table.concat(body, "\n")) then invalid("placeholder") end
      if not vim.islist(value) then
        for field, data in pairs(value) do
          if field == "description" or field == "implementation" then
            if type(data) ~= "string" then invalid(field .. " (expected text)") end
          elseif field == "insertions" then
            if type(data) ~= "table" or vim.islist(data) then invalid(field .. " (expected an object)") end
            for section, lines in pairs(data) do
              if section ~= "start" and section ~= "body-line" and section ~= "footer" then
                invalid("insertion field " .. section)
              end
              if not line_list(lines) then invalid(section .. " (expected a list of lines)") end
            end
          elseif field ~= "body" then
            invalid("block field " .. field)
          end
        end
      end
    else
      validate_catalog(value, location)
    end
  end
end

local function load_blackboxes(filetype)
  if not filetype:match("^[%w_.-]+$") then return end

  local path = catalog_path .. filetype .. ".json"
  if vim.fn.filereadable(path) == 0 then return end

  local ok, catalog = pcall(function()
    local decoded = vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
    if type(decoded) ~= "table" or vim.islist(decoded) then error("expected an object", 0) end
    validate_catalog(decoded, path)
    return decoded
  end)
  if ok then return catalog end
  vim.notify("Blackboxdawg: invalid catalog " .. path .. ": " .. catalog, vim.log.levels.ERROR)
end

local function contains_block(lines, block)
  for i = 1, #lines - #block + 1 do
    local matches = true
    for j, line in ipairs(block) do
      if lines[i + j - 1] ~= line then
        matches = false
        break
      end
    end
    if matches then return true end
  end
  return false
end

local function start_offset(lines, filetype)
  local offset = lines[1]:match("^#!") and 1 or 0
  if filetype == "python" then
    local function encoding(line)
      return line and line:match("^%s*#.*coding[:=]%s*[%w_.-]+")
    end
    if encoding(lines[1]) then
      return 1
    end
    if (lines[1]:match("^%s*#") or lines[1]:match("^%s*$")) and encoding(lines[2]) then
      return 2
    end
  end
  return offset
end

local function plan_edits(sections, lines, filetype, cursor)
  local edits = {}
  local row = cursor[1]
  local footer = sections.footer or {}
  local start = sections.start or {}
  local inline = sections["body-line"] or {}

  if #footer > 0 and not contains_block(lines, footer) then
    edits[#edits + 1] = { #lines, footer }
  end
  if #inline > 0 then
    local indent = lines[row]:match("^%s*")
    edits[#edits + 1] = { row - 1, vim.tbl_map(function(line)
      return line == "" and "" or indent .. line
    end, inline) }
    row = row + #inline
  end
  if #start > 0 and not contains_block(lines, start) then
    local offset = start_offset(lines, filetype)
    if offset >= cursor[1] then offset = offset + #inline end
    edits[#edits + 1] = { offset, start }
    if offset < row then row = row + #start end
  end
  return edits, { row, cursor[2] }
end

local function apply_edits(edits, cursor, snippet)
  if #edits == 0 and not snippet then return end
  -- Close any prior undo block without changing the option value or scope.
  vim.cmd("let &g:undolevels = &g:undolevels")
  for _, edit in ipairs(edits) do
    vim.api.nvim_buf_set_lines(0, edit[1], edit[1], false, edit[2])
  end
  vim.api.nvim_win_set_cursor(0, cursor)
  if snippet then
    luasnip.snip_expand(snippet, { pos = { cursor[1] - 1, cursor[2] } })
  end
  vim.cmd("let &g:undolevels = &g:undolevels")
end

local function insert_block(block)
  local body = block.body or block
  local snippet
  if #body > 0 then
    local ok, parsed = pcall(luasnip.parser.parse_snippet, "", table.concat(body, "\n"), {
      trim_empty = false, dedent = false,
    })
    if not ok then
      vim.notify("Blackboxdawg: invalid snippet: " .. tostring(parsed), vim.log.levels.ERROR)
      return
    end
    snippet = parsed
  end
  local edits, cursor = plan_edits(
    block.insertions or {},
    vim.api.nvim_buf_get_lines(0, 0, -1, false),
    vim.bo.filetype,
    vim.api.nvim_win_get_cursor(0)
  )
  apply_edits(edits, cursor, snippet)
end

local function select_blackbox(blackboxes, back, selected)
  local keys = vim.tbl_filter(function(key) return key ~= "_description" end, vim.tbl_keys(blackboxes))
  if #keys == 0 then
    if back then back() end
    return
  end
  table.sort(keys)

  menu.select(keys, {
    prompt = " 🐾 === Blackboxdawg === 🐾 ",
    entries = blackboxes,
    back = back,
    selected = selected,
  }, function(key)
    if not key then return end

    local value = blackboxes[key]
    if is_block(value) then
      insert_block(value)
    else
      select_blackbox(value, function()
        select_blackbox(blackboxes, back, key)
      end)
    end
  end)
end

local function open()
  local blackboxes = load_blackboxes(vim.bo.filetype)
  if blackboxes then
    select_blackbox(blackboxes)
  end
end

return { open = open }
