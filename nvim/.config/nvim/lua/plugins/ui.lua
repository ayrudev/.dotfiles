vim.cmd.colorscheme("tokyonight-moon")

require("lualine").setup({
  options = {
    theme = "tokyonight",
    section_separators = { left = "", right = "" },
    component_separators = { left = "", right = "" },
  },
})

require("mini.tabline").setup()

require("which-key").setup({
  preset = "helix",
  delay = 0,
  spec = {
    { "<leader>b", group = "[B]uffer" },
    { "<leader>c", group = "[C]ode" },
    { "<leader>f", group = "[F]iles" },
    { "<leader>r", group = "[R]ename" },
  },
})
vim.keymap.set("n", "<leader>?", function()
  require("which-key").show({ global = true })
end, { desc = "Show all keymaps" })

require("gitsigns").setup()

require("nvim-highlight-colors").setup({ render = "virtual" })

require("todo-comments").setup()
vim.keymap.set("n", "<leader>ft", "<cmd>TodoFzfLua<CR>", { desc = "Find TODOs" })
