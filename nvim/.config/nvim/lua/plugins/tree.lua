local api = require("nvim-tree.api")

local function on_attach(buf)
  api.map.on_attach.default(buf) -- start from the default keys, g? lists them

  local function map(key, action, desc)
    vim.keymap.set("n", key, action, { buffer = buf, nowait = true, desc = desc })
  end
  map("l", api.node.open.edit, "Open")
  map("h", api.node.navigate.parent_close, "Close folder")
  map("s", api.node.open.horizontal, "Open in horizontal split")
  map("v", api.node.open.vertical, "Open in vertical split")
end

require("nvim-tree").setup({
  on_attach = on_attach,
  view = { side = "right", width = 35 },
  update_focused_file = { enable = true }, -- follow the file you are editing
  filters = { dotfiles = false, git_ignored = false }, -- false means "don't hide them"
})

vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
vim.keymap.set("n", "<leader>o", "<cmd>NvimTreeFocus<CR>", { desc = "Focus file tree" })
