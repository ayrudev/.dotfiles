-- No background of its own, so the terminal's shows through
require("tokyonight").setup({
  transparent = true,
  styles = { sidebars = "transparent", floats = "transparent" },
  on_colors = function(colors)
    colors.bg_statusline = colors.none
  end,
  on_highlights = function(highlights)
    highlights.MiniTablineFill = {} -- the empty part of the tab line
  end,
})

-- Moon on a dark terminal, Day on a light one. Also switches while Neovim is open.
vim.cmd.colorscheme("tokyonight")

require("lualine").setup({
  options = {
    theme = "auto", -- follows the colorscheme, also when it turns light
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
