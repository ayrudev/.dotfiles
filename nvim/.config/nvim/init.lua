require("config.options")
require("config.keymaps")
require("config.pack") -- downloads and loads the plugins, so it comes before their setup

require("plugins.ui")
require("plugins.tree")
require("plugins.fzf")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.completion")
require("plugins.format")
require("plugins.editing")
