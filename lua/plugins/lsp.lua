return {
  -- Installer LSP/formatter (:Mason)
  { "mason-org/mason.nvim", cmd = "Mason", opts = { ui = { border = "rounded" } } },

  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim", "Snacks" } } } },
      })
      -- C#: matikan NuGet audit (cek kerentanan online) saat LSP memuat proyek -> jauh lebih cepat
      vim.lsp.config("csharp_ls", { cmd_env = { NuGetAudit = "false" } })
      require("mason-lspconfig").setup({
        -- Tambah bahasa lain lewat :Mason atau di sini
        ensure_installed = { "lua_ls", "ts_ls", "pyright", "jsonls", "bashls", "csharp_ls" },
        automatic_enable = true,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local map = function(l, r, d) vim.keymap.set("n", l, r, { buffer = ev.buf, desc = d }) end
          map("gd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
          map("<F12>", function() Snacks.picker.lsp_definitions() end, "Go to definition")
          map("gr", function() Snacks.picker.lsp_references() end, "References")
          map("<S-F12>", function() Snacks.picker.lsp_references() end, "References")
          map("<F2>", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Quick fix / code action")
          map("<leader>cd", vim.diagnostic.open_float, "Show error")
          map("<F8>", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next problem")
        end,
      })
    end,
  },

  -- Format on save
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      { "<leader>cf", function() require("conform").format({ lsp_format = "fallback" }) end, desc = "Format document" },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format" },
        javascript = { "prettier" }, typescript = { "prettier" },
        javascriptreact = { "prettier" }, typescriptreact = { "prettier" },
        json = { "prettier" }, css = { "prettier" }, html = { "prettier" },
        markdown = { "prettier" }, yaml = { "prettier" },
      },
      format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
    },
  },
}
