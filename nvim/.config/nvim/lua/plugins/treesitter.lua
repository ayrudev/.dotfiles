-- Parsers to install. Ones that are already installed are skipped.
require("nvim-treesitter").install({ "c", "cpp", "java", "python", "qmljs", "lua" })

vim.api.nvim_create_autocmd("FileType", {
  -- These are filetypes, not parser names: QML files are "qml", their parser is "qmljs"
  pattern = { "c", "cpp", "java", "python", "qml", "lua" },
  callback = function()
    -- pcall because the parser may still be downloading on the first start
    if pcall(vim.treesitter.start) then
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
