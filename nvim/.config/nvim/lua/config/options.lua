local opt = vim.opt

-- Appearance
opt.number = true -- Show absolute line numbers
opt.relativenumber = true -- Show relative line numbers (great for motions)
opt.wrap = false -- Disable line wrapping
opt.scrolloff = 8 -- Keeps 8 lines above and below cursor at all times
opt.cursorline = true -- Highlight current line
opt.laststatus = 3 -- Use a single global statusline
opt.signcolumn = "yes" -- Always reserve space for signs (prevents text shifting when diagnostics/gitsigns appear)
opt.guicursor = "n-v-c-sm:block,i-ci-ve:hor20,r-cr-o:hor20" -- Block cursor in normal mode, underline in insert mode

-- Tabs & Indentation
opt.tabstop = 2 -- Number of spaces tabs count for
opt.shiftwidth = 2 -- Size of an indent
opt.expandtab = true -- Use spaces instead of tabs

-- Search
opt.ignorecase = true -- Case-insensitive searching...
opt.smartcase = true -- ...unless uppercase is used

-- Window Management
opt.splitright = true -- Splits to the right of current
opt.splitbelow = true -- Horizontal splits below current

-- System & History
opt.undofile = true -- Save undo history to a file (persists across sessions)
opt.updatetime = 250 -- Faster response time for CursorHold events (gitsigns, hover, etc.)
opt.timeoutlen = 400 -- Max wait (ms) for a mapped key sequence like <leader>d before giving up
-- opt.clipboard = "unnamedplus" -- Use the system clipboard for yank/paste

vim.diagnostic.config({
  virtual_text = true,
})
