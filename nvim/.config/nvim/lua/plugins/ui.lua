-- Colors from the wallpaper on top of Tokyo Night's, see matugen/templates/nvim.lua. The
-- file is read every time, because it changes with the wallpaper.
local colors_dir = vim.fn.stdpath("config") .. "/lua/config"
for _, style in ipairs({ "moon", "day" }) do
  require("tokyonight.colors").styles[style] = function(opts)
    local palette = require("tokyonight.colors." .. style)
    palette = type(palette) == "function" and palette(opts) or vim.deepcopy(palette) -- day is a function
    local ok, colors = pcall(dofile, colors_dir .. "/colors.lua") -- it doesn't exist before the first matugen
    return ok and vim.tbl_extend("force", palette, colors) or palette
  end
end

-- No background of its own, so the terminal's shows through
require("tokyonight").setup({
  transparent = true,
  styles = { sidebars = "transparent", floats = "transparent" },
  on_colors = function(colors)
    colors.bg_statusline = colors.none
    colors.black = colors.bg -- the text on colored backgrounds
    colors.bg_visual = colors.blue0
  end,
  on_highlights = function(highlights, colors)
    highlights.MiniTablineFill = {} -- the empty part of the tab line
    for _, group in ipairs({ "LineNr", "LineNrAbove", "LineNrBelow" }) do
      highlights[group] = { fg = colors.dark3 } -- the usual color is hard to read here
    end
  end,
})

-- Moon on a dark terminal, Day on a light one. Also switches while Neovim is open.
vim.cmd.colorscheme("tokyonight")

-- Load it again when matugen writes new colors. It watches the folder, not the file, so
-- it still works if the file is replaced.
local reload = assert(vim.uv.new_timer())
assert(vim.uv.new_fs_event()):start(colors_dir, {}, function(_, name)
  if name == "colors.lua" then
    -- wait a bit, the file may be half written
    reload:start(100, 0, vim.schedule_wrap(function()
      vim.cmd.colorscheme("tokyonight")
    end))
  end
end)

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
