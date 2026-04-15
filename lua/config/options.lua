-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- VSCode-like options
vim.opt.cursorline = true -- Highlight current line
vim.opt.scrolloff = 8 -- Keep 8 lines above/below cursor
vim.opt.sidescrolloff = 8 -- Keep 8 columns left/right of cursor
vim.opt.wrap = false -- Don't wrap lines (VSCode default)
vim.opt.mouse = "a" -- Enable mouse support
vim.opt.clipboard = "unnamedplus" -- Use system clipboard (Ctrl+C/V work)
vim.opt.termguicolors = true -- True color support
vim.opt.ignorecase = true -- Case insensitive search
vim.opt.smartcase = true -- Unless uppercase is used
vim.opt.tabstop = 4 -- Tab width (VSCode default)
vim.opt.shiftwidth = 4 -- Indent width (VSCode default)
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.autoindent = true -- Auto indent
vim.opt.smartindent = true -- Smart indent
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Relative line numbers
vim.opt.signcolumn = "yes" -- Always show sign column
vim.opt.updatetime = 100 -- Faster update time
vim.opt.timeoutlen = 200 -- Faster key sequence completion
vim.opt.ttimeoutlen = 0 -- Instant mode switch (insert→normal等)
vim.opt.splitbelow = true -- Open horizontal splits below
vim.opt.splitright = true -- Open vertical splits to the right
