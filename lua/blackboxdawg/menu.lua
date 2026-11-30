local function preview_lines(entry, filetype)
  if not entry then return {} end
  if not entry.body and not vim.islist(entry) then
    if not entry._description then return {} end
    return vim.split("## Descripción\n\n" .. entry._description, "\n", { plain = true })
  end

  local lines = vim.split(table.concat({
    "## Descripción", "", entry.description or "—", "",
    "## Implementación", "", entry.implementation or "—", "",
    "## Vista previa",
  }, "\n"), "\n", { plain = true })
  local insertions = entry.insertions or {}
  for _, section in ipairs({
    { "Inicio", insertions.start },
    { "En línea", insertions["body-line"] },
    { "En el cursor", entry.body or entry },
    { "Footer", insertions.footer },
  }) do
    local code = section[2]
    if code and #code > 0 then
      local fence = "```"
      for _, line in ipairs(code) do
        for run in line:gmatch("`+") do
          if #run >= #fence then fence = run .. "`" end
        end
      end
      vim.list_extend(lines, { "", "### " .. section[1], "", fence .. filetype })
      vim.list_extend(lines, code)
      table.insert(lines, fence)
    end
  end
  return lines
end

local function select(items, opts, on_choice)
  local origin = vim.api.nvim_get_current_win()
  local filetype = vim.bo[vim.api.nvim_win_get_buf(origin)].filetype
  local cursor = vim.api.nvim_win_get_cursor(origin)
  local screen = vim.fn.screenpos(origin, cursor[1], cursor[2] + 1)
  local preview_height = math.max(1, math.min(12, math.floor(vim.o.lines / 3)))
  local preview_row = math.max(0, vim.o.lines - preview_height - 3)
  local buffer = vim.api.nvim_create_buf(false, true)
  local width = vim.fn.strdisplaywidth(opts.prompt)
  local selected_row = 1

  for row, item in ipairs(items) do
    width = math.max(width, vim.fn.strdisplaywidth(item))
    if item == opts.selected then selected_row = row end
  end

  -- Show the choices in a temporary buffer near the original cursor.
  vim.api.nvim_buf_set_lines(buffer, 0, -1, false, items)
  vim.bo[buffer].bufhidden = "wipe"
  vim.bo[buffer].modifiable = false

  local menu_width = math.min(width + 2, math.max(1, vim.o.columns - 2))
  local menu_height = math.min(#items, 10, math.max(1, preview_row - 2))
  local window = vim.api.nvim_open_win(buffer, true, {
    relative = "editor",
    row = math.max(0, math.min(screen.row, preview_row - menu_height - 2)),
    col = math.max(0, math.min(screen.col - 1, vim.o.columns - menu_width - 2)),
    width = menu_width,
    height = menu_height,
    style = "minimal",
    border = "rounded",
    title = opts.prompt,
  })
  vim.wo[window].cursorline = true
  vim.wo[window].wrap = false
  vim.wo[window].winblend = 15
  vim.api.nvim_win_set_cursor(window, { selected_row, 0 })

  local preview = vim.api.nvim_create_buf(false, true)
  vim.bo[preview].bufhidden = "wipe"
  local preview_window = vim.api.nvim_open_win(preview, false, {
    relative = "editor",
    row = preview_row,
    col = 0,
    width = math.max(1, vim.o.columns - 2),
    height = preview_height,
    style = "minimal",
    border = "rounded",
    title = "Vista previa · Ctrl-F / Ctrl-B",
  })
  vim.wo[preview_window].wrap = true

  local previous_item
  local function update_preview()
    local item = items[vim.api.nvim_win_get_cursor(window)[1]]
    if item == previous_item then return end
    local entry = opts.entries and opts.entries[item]
    vim.bo[preview].modifiable = true
    vim.api.nvim_buf_set_lines(preview, 0, -1, false, preview_lines(entry, filetype))
    vim.bo[preview].modifiable = false
    vim.api.nvim_win_set_cursor(preview_window, { 1, 0 })
    if previous_item == nil then
      -- Attach Markdown renderers after the preview window has content.
      vim.bo[preview].filetype = "markdown"
    else
      -- The preview is not focused, so signal its content change explicitly.
      vim.api.nvim_exec_autocmds("TextChanged", { buffer = preview, modeline = false })
    end
    previous_item = item
  end

  vim.api.nvim_create_autocmd("CursorMoved", { buffer = buffer, callback = update_preview })
  vim.api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(window),
    once = true,
    callback = function()
      if vim.api.nvim_win_is_valid(preview_window) then
        vim.api.nvim_win_close(preview_window, true)
      end
    end,
  })
  update_preview()

  -- Close the menu and restore focus before opening a submenu or inserting.
  local function finish(action, choice)
    vim.api.nvim_win_close(window, true)
    if vim.api.nvim_win_is_valid(origin) then
      vim.api.nvim_set_current_win(origin)
      action(choice)
    end
  end

  local mapping = { buffer = buffer, silent = true, nowait = true }

  -- Keep navigation local to the menu.
  vim.keymap.set("n", "j", "j", mapping)
  vim.keymap.set("n", "k", "k", mapping)
  vim.keymap.set("n", "<Down>", "j", mapping)
  vim.keymap.set("n", "<Up>", "k", mapping)
  for _, key in ipairs({ "<C-f>", "<C-b>" }) do
    vim.keymap.set("n", key, function()
      vim.api.nvim_win_call(preview_window, function()
        vim.cmd.normal({ vim.keycode(key), bang = true })
      end)
    end, mapping)
  end
  local function accept()
    finish(on_choice, items[vim.api.nvim_win_get_cursor(window)[1]])
  end
  vim.keymap.set("n", "<CR>", accept, mapping)
  vim.keymap.set("n", "<Right>", accept, mapping)
  vim.keymap.set("n", "<Left>", function()
    if opts.back then finish(opts.back) end
  end, mapping)
  vim.keymap.set("n", "<Esc>", function()
    finish(on_choice)
  end, mapping)
end

return { select = select }
