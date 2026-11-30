-- Run after regular Neovim startup with Blackboxdawg on packpath and LuaSnip on runtimepath.
assert(vim.fn.exists(":Blackboxdawg") == 2, "Native package did not register :Blackboxdawg")
assert(not package.loaded.blackboxdawg, "Package startup eagerly loaded the catalog module")
assert(vim.fn.maparg("<BS>i", "n") == "", "Package installed a global open mapping")
for _, mode in ipairs({ "i", "s" }) do
  for _, key in ipairs({ "<C-l>", "<C-j>" }) do
    assert(vim.fn.maparg(key, mode) == "", "Package installed a global snippet mapping")
  end
end

local origin = vim.api.nvim_get_current_win()
vim.bo.filetype = "python"
vim.cmd.Blackboxdawg()
assert(package.loaded.blackboxdawg)
assert(vim.api.nvim_get_current_win() ~= origin, "Command did not open the menu")
local items = vim.api.nvim_buf_get_lines(0, 0, -1, false)
assert(vim.tbl_contains(items, "Funcionalidades"), vim.inspect(items))
vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "xt", false)
assert(vim.api.nvim_get_current_win() == origin, "Closing the menu did not return to the original window")
print("Native package startup, lazy command, and catalog loading passed.")
