return {
  -- JetBrains Darkテーマ (VSCode拡張 mobalic.jetbrains-dark-theme に対応)
  {
    "doums/darcula",
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "darcula",
    },
  },

  -- Breadcrumbs
  {
    "utilyre/barbecue.nvim",
    name = "barbecue",
    version = "*",
    dependencies = {
      "SmiteshP/nvim-navic",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {},
  },

  -- マルチカーソル (Ctrl+D)
  {
    "mg979/vim-visual-multi",
    branch = "master",
    init = function()
      vim.g.VM_maps = {
        ["Find Under"] = "<C-d>",
        ["Find Subword Under"] = "<C-d>",
      }
      vim.g.VM_theme = "iceblue"
    end,
  },

  -- スムーズスクロール
  {
    "karb94/neoscroll.nvim",
    opts = {
      mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "zt", "zz", "zb" },
    },
  },

  -- インデントガイド
  {
    "lukas-reineke/indent-blankline.nvim",
    opts = {
      indent = { char = "│" },
      scope = { enabled = true, show_start = true },
    },
  },

  -- コマンドパレット (LazyVim内蔵のtelescopeにキーを追加)
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      { "<C-S-p>", "<cmd>Telescope commands<cr>", desc = "Command Palette" },
      { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Find File" },
    },
  },

  -- 保存時フォーマット (formatOnSave: true, biome for TS/JS)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        typescript = { "biome" },
        javascript = { "biome" },
        typescriptreact = { "biome" },
        javascriptreact = { "biome" },
        json = { "biome" },
        python = { "ruff_format" },
        rust = { "rustfmt" },
        go = { "gofmt" },
        kotlin = { "ktlint" },
        java = { "google-java-format" },
        lua = { "stylua" },
      },
      format_on_save = {
        timeout_ms = 3000,
        lsp_fallback = true,
      },
    },
  },
}
