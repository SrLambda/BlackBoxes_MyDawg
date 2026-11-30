-- Run from the repository root: nvim --headless -u NONE -l tests/menu.lua
vim.opt.runtimepath:prepend(vim.fn.getcwd())
vim.bo.filetype = "python"
local origin = vim.api.nvim_get_current_win()
local chosen
local initial_markdown
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  once = true,
  callback = function(args)
    initial_markdown = vim.api.nvim_buf_get_lines(args.buf, 0, -1, false)
  end,
})
require("blackboxdawg.menu").select({ "Category", "Snippet", "Legacy" }, {
  prompt = "Blackboxdawg",
  entries = {
    Category = { _description = "Category summary", Hidden = { body = { "hidden()" } } },
    Snippet = {
      description = "What it does",
      implementation = "How it works\n\n**Requirements:** Python",
      body = { "${1:value} = 1$0" },
      insertions = { start = { "import os" }, ["body-line"] = {}, footer = { "# end" } },
    },
    Legacy = { "print('legacy')$0" },
  },
}, function(choice)
  chosen = choice
end)
local menu_win = vim.api.nvim_get_current_win()
local menu_buf = vim.api.nvim_win_get_buf(menu_win)
local preview_win, preview_buf
for _, win in ipairs(vim.api.nvim_list_wins()) do
  local buf = vim.api.nvim_win_get_buf(win)
  if vim.bo[buf].filetype == "markdown" then
    preview_win, preview_buf = win, buf
  end
end
assert(preview_win, "No Markdown preview window")
local function preview()
  return table.concat(vim.api.nvim_buf_get_lines(preview_buf, 0, -1, false), "\n")
end
assert(preview() == "## Descripción\n\nCategory summary", preview())
assert(vim.deep_equal(initial_markdown, { "## Descripción", "", "Category summary" }))
assert(not vim.bo[preview_buf].modifiable)
local changes = 0
vim.api.nvim_create_autocmd("TextChanged", {
  buffer = preview_buf,
  callback = function()
    changes = changes + 1
  end,
})
local function select_row(n)
  vim.api.nvim_win_set_cursor(menu_win, { n, 0 })
  vim.api.nvim_exec_autocmds("CursorMoved", { buffer = menu_buf })
end
select_row(2)
assert(changes == 1, "Markdown preview did not announce its update")
select_row(2)
assert(changes == 1, "Unchanged selection rewrote the preview")
local view = preview()
for _, label in ipairs({
  "## Descripción", "What it does", "## Implementación", "How it works",
  "**Requirements:** Python", "## Vista previa", "### Inicio", "import os",
  "### En el cursor", "${1:value} = 1$0", "### Footer", "# end", "```python",
}) do
  assert(view:find(label, 1, true), label .. " is missing from: " .. view)
end
assert(not view:find("En línea", 1, true), view)
vim.fn.maparg("<C-f>", "n", false, true).callback()
assert(vim.api.nvim_win_get_cursor(preview_win)[1] > 1)
assert(vim.api.nvim_get_current_win() == menu_win)
select_row(3)
assert(changes == 2)
assert(vim.api.nvim_win_get_cursor(preview_win)[1] == 1)
assert(preview():find("print('legacy')$0", 1, true))
vim.fn.maparg("<CR>", "n", false, true).callback()
assert(chosen == "Legacy")
assert(vim.api.nvim_get_current_win() == origin)
assert(not vim.api.nvim_win_is_valid(preview_win))
print("Category, leaf, scrolling, and legacy previews passed.")
