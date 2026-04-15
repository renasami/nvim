-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- VSCode-like keymaps
-- Ctrl+S で保存
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Ctrl+Z / Ctrl+Shift+Z でUndo/Redo
map("n", "<C-z>", "u", { desc = "Undo" })
map("i", "<C-z>", "<C-o>u", { desc = "Undo" })
map("n", "<C-S-z>", "<C-r>", { desc = "Redo" })
map("i", "<C-S-z>", "<C-o><C-r>", { desc = "Redo" })

-- Ctrl+D で単語選択(次の同じ単語を選択) - VSCodeのマルチカーソル的な動作
-- (vim-visual-multiプラグインで対応)

-- Alt+上下 で行移動 (LazyVimデフォルトで対応済み)

-- Ctrl+/ でコメントトグル
map("n", "<C-/>", "gcc", { remap = true, desc = "Toggle Comment" })
map("v", "<C-/>", "gc", { remap = true, desc = "Toggle Comment" })
map("i", "<C-/>", "<Esc>gcc", { remap = true, desc = "Toggle Comment" })

-- Ctrl+` でターミナル (LazyVimでは <C-/>がデフォルトだが<C-`>も追加)
map("n", "<C-`>", function()
  Snacks.terminal()
end, { desc = "Toggle Terminal" })
map("t", "<C-`>", "<cmd>close<cr>", { desc = "Hide Terminal" })

-- Ctrl+Shift+E でファイルエクスプローラ
map("n", "<C-S-e>", "<cmd>Neotree toggle<cr>", { desc = "Toggle Explorer" })

-- Ctrl+Shift+F でグローバル検索
map("n", "<C-S-f>", function()
  require("telescope.builtin").live_grep()
end, { desc = "Search in Files" })

-- Ctrl+Shift+G で Git (LazyGit)
map("n", "<C-S-g>", function()
  Snacks.lazygit()
end, { desc = "Open LazyGit" })

-- Ctrl+B でサイドバートグル
map("n", "<C-b>", "<cmd>Neotree toggle<cr>", { desc = "Toggle Sidebar" })

-- Ctrl+J でパネル(ターミナル)トグル
map("n", "<C-j>", function()
  Snacks.terminal()
end, { desc = "Toggle Panel" })

-- Tab / Shift+Tab でインデント(ビジュアルモード)
map("v", "<Tab>", ">gv", { desc = "Indent" })
map("v", "<S-Tab>", "<gv", { desc = "Outdent" })

-- Ctrl+Shift+K で行削除
map("n", "<C-S-k>", "dd", { desc = "Delete Line" })
map("i", "<C-S-k>", "<Esc>ddi", { desc = "Delete Line" })

-- Alt+Enter でQuick Fix (VSCodeカスタムキーバインド準拠)
map("n", "<A-CR>", vim.lsp.buf.code_action, { desc = "Code Action (Quick Fix)" })
map("i", "<A-CR>", vim.lsp.buf.code_action, { desc = "Code Action (Quick Fix)" })
