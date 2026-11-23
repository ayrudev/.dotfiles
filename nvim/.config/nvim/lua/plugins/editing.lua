require("nvim-surround").setup()

local autopairs = require("nvim-autopairs")
autopairs.setup({ map_cr = false }) -- Enter is mapped below

-- Enter accepts the selected completion item, otherwise it is a normal new line
vim.keymap.set("i", "<CR>", function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected ~= -1 then
    return vim.keycode("<C-y>")
  end
  return autopairs.autopairs_cr()
end, { expr = true, replace_keycodes = false, desc = "Accept completion or new line" })
