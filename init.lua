local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
vim.opt.runtimepath:prepend(root)
local luasnip = require("luasnip")

dofile(root .. "/plugin/blackboxdawg.lua")
vim.keymap.set("n", "<BS>i", "<Cmd>Blackboxdawg<CR>")

vim.keymap.set({ "i", "s" }, "<C-l>", function()
  if luasnip.jumpable(1) then
    luasnip.jump(1)
  end
end, { silent = true, desc = "Next snippet placeholder" })

vim.keymap.set({ "i", "s" }, "<C-j>", function()
  if luasnip.jumpable(-1) then
    luasnip.jump(-1)
  end
end, { silent = true, desc = "Previous snippet placeholder" })
