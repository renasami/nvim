return {
  -- LSP設定
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- TypeScript
        ts_ls = {
          settings = {
            typescript = {
              organizeImports = { enable = true },
            },
          },
        },
        -- Python (pylance相当)
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "basic", -- VSCode: python.analysis.typeCheckingMode = "basic"
              },
            },
          },
        },
        -- Rust
        rust_analyzer = {},
        -- Go
        gopls = {},
        -- Tailwind CSS
        tailwindcss = {},
        -- TOML
        taplo = {},
        -- ESLint
        eslint = {},
        -- Kotlin
        kotlin_language_server = {},
        -- Java (jdtls)
        jdtls = {},
      },
    },
  },

  -- Tailwind CSS カラーヒント
  {
    "NvChad/nvim-colorizer.lua",
    opts = {
      user_default_options = {
        tailwind = true,
      },
    },
  },

  -- 保存時にorganizeImports実行 (TS/JS)
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- ts_ls の on_attach で organizeImports を保存時に実行
      local on_attach = opts.on_attach
      opts.on_attach = function(client, bufnr)
        if on_attach then
          on_attach(client, bufnr)
        end
        if client.name == "ts_ls" then
          vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.code_action({
                apply = true,
                context = {
                  only = { "source.organizeImports" },
                  diagnostics = {},
                },
              })
            end,
          })
        end
      end
    end,
  },
}
