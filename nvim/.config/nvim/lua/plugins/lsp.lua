-- The servers and formatters come from nix-config, see modules/apps/neovim.nix there.

-- nvim-lspconfig supplies the default config for each server.
-- vim.lsp.config() changes parts of it, vim.lsp.enable() turns the server on.
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { library = { vim.env.VIMRUNTIME } }, -- knows about vim.*
      diagnostics = { globals = { "hl" } }, -- global from the Hyprland config
    },
  },
})

vim.lsp.enable({ "clangd", "jdtls", "pyright", "qmlls", "lua_ls" })

-- Neovim already maps K, grn (rename), gra (code action), grr (references),
-- gri (implementation), [d and ]d (diagnostics), <C-s> in insert mode (signature)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local function map(key, action, desc)
      vim.keymap.set("n", key, action, { buffer = ev.buf, desc = desc })
    end
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
  end,
})
