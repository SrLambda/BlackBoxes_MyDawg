if vim.g.loaded_blackboxdawg then return end

vim.api.nvim_create_user_command("Blackboxdawg", function()
  require("blackboxdawg").open()
end, { desc = "Open the Blackboxdawg catalog" })

vim.g.loaded_blackboxdawg = true
