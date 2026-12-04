return {
  -- Auto tutup kurung/kutip
  { "echasnovski/mini.pairs", event = "InsertEnter", opts = {} },

  -- Syntax highlighting (Tree-sitter)
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Parser bawaan Neovim (lua, vim, markdown, c, ...) langsung aktif.
      -- Bahasa lain: :TSInstall python typescript ... (butuh gcc + tree-sitter CLI)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev)
          if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
