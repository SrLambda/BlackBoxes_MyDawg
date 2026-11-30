local luasnip = require("luasnip")
local menu = require("blackboxdawg.menu")

local catalog_path = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h") .. "/catalog/"

local function load_blackboxes(filetype)
  if not filetype:match("^[%w_.-]+$") then return end

  local path = catalog_path .. filetype .. ".json"
  if vim.fn.filereadable(path) == 0 then return end

  local ok, catalog = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
  end)
  if ok and type(catalog) == "table" and not vim.islist(catalog) then
    return catalog
  end
  vim.notify("Blackboxdawg: invalid catalog: " .. path, vim.log.levels.ERROR)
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

local function insert_block(block)
  local body = block.body or block
  if block.insertions then
    local sections = block.insertions
    local cursor = vim.api.nvim_win_get_cursor(0)
    local row, col = cursor[1], cursor[2]
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local footer = sections.footer or {}
    local start = sections.start or {}
    local inline = sections["body-line"] or {}

    -- Apply fixed edits from bottom to top, then expand at the original position.
    if #footer > 0 and not contains_block(lines, footer) then
      vim.api.nvim_buf_set_lines(0, #lines, #lines, false, footer)
    end
    if #inline > 0 then
      local indent = lines[row]:match("^%s*")
      local indented = vim.tbl_map(function(line)
        return line == "" and "" or indent .. line
      end, inline)
      vim.api.nvim_buf_set_lines(0, row - 1, row - 1, false, indented)
      row = row + #inline
    end
    if #start > 0 and not contains_block(lines, start) then
      local offset = start_offset(lines, vim.bo.filetype)
      -- Include any inline insertion already made at the same boundary after start.
      if offset >= cursor[1] and #inline > 0 then
        offset = offset + #inline
      end
      vim.api.nvim_buf_set_lines(0, offset, offset, false, start)
      if offset < row then row = row + #start end
    end
    vim.api.nvim_win_set_cursor(0, { row, col })
  end
  if #body > 0 then
    luasnip.lsp_expand(table.concat(body, "\n"))
  end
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
    if value.body or vim.islist(value) then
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
