-- Run from the repository root with LuaSnip available on runtimepath:
-- nvim --headless -u NONE --cmd 'set rtp+=/path/to/LuaSnip' -l tests/catalog.lua
local root = vim.fn.getcwd()
local fixture = vim.fn.tempname()
vim.fn.mkdir(fixture .. "/lua/blackboxdawg", "p")
vim.fn.mkdir(fixture .. "/catalog", "p")
vim.fn.writefile(vim.fn.readfile(root .. "/lua/blackboxdawg/init.lua"), fixture .. "/lua/blackboxdawg/init.lua")

local catalog = {
  _description = "Root metadata",
  Empty = { _description = "Category without blocks" },
  Nested = {
    _description = "Nested category summary",
    Example = {
      description = "**Markdown**",
      body = { "${1:value} = 1$0" },
      insertions = {
        start = { "import os" },
        ["body-line"] = { "# Before the current line", "import sys" },
        footer = { "", "# End of file" },
      },
    },
  },
}
local path = fixture .. "/catalog/python.json"
vim.fn.writefile({ vim.json.encode(catalog) }, path)
vim.fn.writefile({ "Invalid JSON to detect eager loading." }, fixture .. "/catalog/sql.json")

local menus = {}
local menu_stub = {
  select = function(items, opts, choose)
    assert(not vim.tbl_contains(items, "_description"), "Category metadata appeared as an entry")
    local key = items[1] == "Empty" and items[2] or items[1]
    table.insert(menus, key)
    if key == "Nested" then
      assert(opts.entries[key]._description == "Nested category summary")
    end
    if key == "Example" then
      assert(opts.entries[key].description == "**Markdown**")
    end
    choose(key)
  end,
}
package.loaded["blackboxdawg.menu"] = menu_stub
local function eq(expected, actual)
  assert(vim.deep_equal(expected, actual), vim.inspect(actual))
end
local function check()
  local plugin = dofile(fixture .. "/lua/blackboxdawg/init.lua")
  local buf = vim.api.nvim_get_current_buf()
  local function lines()
    return vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  end
  vim.wo.virtualedit = "onemore"
  vim.bo.filetype = "python"
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, {
    "#!/usr/bin/env python3",
    "# coding: utf-8",
    "def run():",
    "    ",
  })
  vim.api.nvim_win_set_cursor(0, { 4, 4 })
  plugin.open()
  eq({ "Nested", "Example" }, menus)
  eq({
    "#!/usr/bin/env python3",
    "# coding: utf-8",
    "import os",
    "def run():",
    "    # Before the current line",
    "    import sys",
    "    value = 1",
    "",
    "# End of file",
  }, lines())
  assert(require("luasnip").jumpable(1), "body did not create a LuaSnip placeholder")
  require("luasnip").unlink_current()

  vim.api.nvim_buf_set_lines(buf, 7, 7, false, { "    " })
  vim.api.nvim_win_set_cursor(0, { 8, 4 })
  plugin.open()
  local function count(line)
    return #vim.tbl_filter(function(item) return item == line end, lines())
  end
  eq(1, count("import os"))
  eq(1, count("# End of file"))
  eq(2, count("    value = 1"))
  require("luasnip").unlink_current()

  vim.bo.filetype = "unlisted"
  plugin.open()
  eq(4, #menus)
  vim.bo.filetype = "python"
  vim.fn.writefile({ vim.json.encode({ _description = "Only metadata" }) }, path)
  plugin.open()
  eq(4, #menus)
  vim.fn.writefile({ vim.json.encode({ Reloaded = { body = { "pass$0" } } }) }, path)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "" })
  vim.api.nvim_win_set_cursor(0, { 1, 0 })
  plugin.open()
  eq("Reloaded", menus[#menus])
  eq({ "pass" }, lines())
end

local function check_navigation()
  package.loaded["blackboxdawg.menu"] = nil
  vim.opt.runtimepath:prepend(root)
  local plugin = dofile(fixture .. "/lua/blackboxdawg/init.lua")
  local leaf = { body = { "pass$0" } }
  vim.fn.writefile({ vim.json.encode({
    ["A leaf"] = leaf,
    ["B category"] = {
      _description = "Parent category",
      ["A leaf"] = leaf,
      ["B nested"] = { ["Only leaf"] = leaf, _description = "Nested category" },
    },
  }) }, path)
  local origin = vim.api.nvim_get_current_win()
  local origin_buf = vim.api.nvim_get_current_buf()
  local function press(key)
    vim.api.nvim_feedkeys(vim.keycode(key), "xt", false)
  end
  local function selected()
    local row = vim.api.nvim_win_get_cursor(0)[1]
    return vim.api.nvim_buf_get_lines(0, row - 1, row, false)[1]
  end

  press("<Esc>") -- Drain any mode changes queued by the previous LuaSnip fixture.
  vim.api.nvim_buf_set_lines(origin_buf, 0, -1, false, { "" })
  vim.api.nvim_win_set_cursor(origin, { 1, 0 })
  plugin.open()
  local root_window = vim.api.nvim_get_current_win()
  press("<Left>")
  eq(root_window, vim.api.nvim_get_current_win())
  eq("A leaf", selected())
  press("<Down><Right>")
  eq("A leaf", selected())
  press("<Down><CR>")
  eq("Only leaf", selected())
  press("<Left>")
  eq("B nested", selected())
  local preview
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == "markdown" then
      preview = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    end
  end
  eq({ "## Descripción", "", "Nested category" }, preview)
  press("<Left>")
  eq("B category", selected())
  press("<Right><Right>")
  eq(origin, vim.api.nvim_get_current_win())
  eq({ "pass" }, vim.api.nvim_buf_get_lines(origin_buf, 0, -1, false))

  plugin.open()
  press("<Down><Right><Esc>")
  eq(origin, vim.api.nvim_get_current_win())
  eq({ origin }, vim.api.nvim_list_wins())
  eq({ "pass" }, vim.api.nvim_buf_get_lines(origin_buf, 0, -1, false))
end

local function check_insertion()
  package.loaded["blackboxdawg.menu"] = menu_stub
  local plugin = dofile(fixture .. "/lua/blackboxdawg/init.lua")
  local api = vim.api
  local snip = require("luasnip")
  local function write(entry)
    vim.fn.writefile({ vim.json.encode({ Case = entry }) }, path)
  end
  local function lines()
    return api.nvim_buf_get_lines(0, 0, -1, false)
  end
  local function flush()
    api.nvim_feedkeys("", "x", false)
  end
  vim.cmd.enew({ bang = true })
  vim.bo.filetype = "python"
  vim.wo.virtualedit = "onemore"
  local original = { "    π + tail", "keep" }
  local prior = { original[1], "prior edit" }
  api.nvim_buf_set_lines(0, 0, -1, false, original)
  vim.cmd("let &g:undolevels = &g:undolevels")
  api.nvim_buf_set_lines(0, 1, 2, false, { prior[2] })
  api.nvim_win_set_cursor(0, { 1, #"    π" })
  write({
    body = { "(${1:first},", "  ${2:second})$0" },
    insertions = {
      start = { "start" },
      ["body-line"] = { "line", "", "  nested" },
      footer = { "end" },
    },
  })
  plugin.open()
  flush()
  eq({
    "start", "    line", "", "      nested",
    "    π(first,", "      second) + tail",
    prior[2], "end",
  }, lines())
  eq({ 5, #"    π(" }, api.nvim_win_get_cursor(0))
  assert(snip.jump(1), "could not jump to second placeholder")
  flush()
  eq({ 6, 6 }, api.nvim_win_get_cursor(0))
  assert(snip.jump(-1), "could not jump back to first placeholder")
  flush()
  eq({ 5, #"    π(" }, api.nvim_win_get_cursor(0))
  assert(snip.jump(1) and snip.jump(1), "could not jump to exit")
  flush()
  -- Draining typeahead exits Insert mode, moving left from $0 onto the ")".
  eq({ 6, #"      second" }, api.nvim_win_get_cursor(0))
  vim.cmd("silent undo")
  eq(prior, lines())
  vim.cmd("silent undo")
  eq(original, lines())

  write({ body = {}, insertions = { start = { "start" }, ["body-line"] = { "line" } } })
  api.nvim_win_set_cursor(0, { 1, #"    π" })
  plugin.open()
  eq({ "start", "    line", original[1], original[2] }, lines())
  eq({ 3, #"    π" }, api.nvim_win_get_cursor(0))
  vim.cmd("silent undo")
  eq(original, lines())

  local notify = vim.notify
  local errors = {}
  vim.notify = function(message, level)
    eq(vim.log.levels.ERROR, level)
    errors[#errors + 1] = message
  end
  local bad_entries = {
    { body = { "${1:unclosed" }, insertions = { start = { "not inserted" } } },
    { body = { "${1!}" } },
    { body = { "pass", 42 } },
    { body = { "pass\npass" } },
    { body = { "pass" }, description = false },
    { body = { "pass" }, implementation = {} },
    { body = { "pass" }, insertions = { start = "not a list" } },
    { body = { "pass" }, insertions = { footer = { false } } },
    { body = { "pass" }, insertions = { cursor = { "unknown field" } } },
    { insertions = { footer = { "missing body" } } },
    { _description = 42 },
    false,
  }
  local before = api.nvim_win_get_cursor(0)
  local tick = api.nvim_buf_get_changedtick(0)
  local menu_count = #menus
  for index, entry in ipairs(bad_entries) do
    write(entry)
    plugin.open()
    eq(index, #errors)
    assert(errors[index]:find("/Case", 1, true), errors[index])
    eq(original, lines())
    eq(before, api.nvim_win_get_cursor(0))
    eq(tick, api.nvim_buf_get_changedtick(0))
    eq(menu_count, #menus)
  end
  vim.notify = notify
end

local ok, err = xpcall(function()
  check()
  check_navigation()
  check_insertion()
end, debug.traceback)
vim.fn.delete(fixture, "rf")
assert(ok, err)
print("Catalog loading, placement, deduplication, LuaSnip navigation, undo and validation passed.")
