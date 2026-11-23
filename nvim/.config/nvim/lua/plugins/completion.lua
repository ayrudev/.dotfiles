-- Neovim's own completion, no plugin. See :h ins-autocompletion
vim.o.autocomplete = true -- open the menu while typing
vim.o.complete = "o,.,w,b" -- language server, this buffer, other windows, other buffers
vim.o.completeopt = "menuone,noselect,popup" -- select nothing until asked, show docs beside the menu

-- Lets accepted items expand snippets and add imports
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf)
    end
  end,
})
