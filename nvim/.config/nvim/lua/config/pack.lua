-- Plugin manager built into Neovim, see :h vim.pack
-- Update with :lua vim.pack.update()

-- Treesitter parsers have to match the plugin, so update them together
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  -- Helpers used by other plugins
  gh("nvim-tree/nvim-web-devicons"), -- icons
  gh("nvim-lua/plenary.nvim"), -- needed by todo-comments

  -- UI
  gh("folke/tokyonight.nvim"),
  gh("nvim-lualine/lualine.nvim"),
  gh("echasnovski/mini.tabline"),
  gh("folke/which-key.nvim"),
  gh("lewis6991/gitsigns.nvim"),
  gh("brenoprata10/nvim-highlight-colors"),
  gh("folke/todo-comments.nvim"),

  -- Files
  gh("nvim-tree/nvim-tree.lua"),
  gh("ibhagwan/fzf-lua"),

  -- Languages
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
  gh("mason-org/mason.nvim"),
  gh("neovim/nvim-lspconfig"),
  gh("stevearc/conform.nvim"),

  -- Editing
  gh("windwp/nvim-autopairs"),
  gh("kylechui/nvim-surround"),
})
