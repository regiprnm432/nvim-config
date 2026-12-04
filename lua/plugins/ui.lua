return {
  -- Tema mirip VS Code Dark+
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("vscode").setup({ italic_comments = true })
      vim.cmd.colorscheme("vscode")
    end,
  },

  -- Ikon (pengganti nvim-web-devicons, lebih ringan)
  {
    "echasnovski/mini.icons",
    opts = {},
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },

  -- Tab file di atas
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        close_command = function(n) Snacks.bufdelete(n) end,
        always_show_bufferline = true,
        offsets = {
          { filetype = "snacks_layout_box", text = "EXPLORER", highlight = "Directory", text_align = "left" },
        },
      },
    },
  },

  -- Status bar
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = { theme = "vscode", globalstatus = true, component_separators = "", section_separators = "" },
      sections = {
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "diagnostics", "encoding", "filetype" },
      },
    },
  },

  -- Popup bantuan shortcut (tekan Space lalu tunggu)
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>a", group = "AI / Claude" },
        { "<leader>c", group = "Code" },
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git" },
      },
    },
  },
}
