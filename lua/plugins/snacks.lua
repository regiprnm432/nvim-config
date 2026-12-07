-- snacks.nvim: explorer, fuzzy finder, terminal, dashboard, dll dalam 1 plugin
return {
  "folke/snacks.nvim",
  lazy = false,
  priority = 900,
  opts = {
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    explorer = { enabled = true, replace_netrw = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = {
      enabled = true,
      sources = { explorer = { hidden = true, ignored = false } },
    },
    quickfile = { enabled = true },
    terminal = { enabled = true },
    words = { enabled = true },
  },
  keys = {
    -- Ala VS Code
    { "<C-p>", function() Snacks.picker.files() end, desc = "Go to file (Ctrl+P)" },
    { "<C-b>", function() Snacks.explorer() end, desc = "Toggle explorer (Ctrl+B)" },
    { "<C-`>", function() Snacks.terminal() end, mode = { "n", "t" }, desc = "Toggle terminal" },
    { "<C-\\>", function() Snacks.terminal() end, mode = { "n", "t" }, desc = "Toggle terminal" },
    { "<leader>e", function() Snacks.explorer() end, desc = "Explorer" },
    { "<leader>:", function() Snacks.picker.commands() end, desc = "Command palette" },
    {
      "<leader>?",
      function()
        Snacks.win({
          file = vim.fn.stdpath("config") .. "/CHEATSHEET.md",
          width = 0.85, height = 0.9, border = "rounded", title = " Cheatsheet ",
          bo = { modifiable = false },
          wo = { wrap = false, conceallevel = 0, spell = false },
        })
      end,
      desc = "Cheatsheet",
    },
    -- Find
    { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart find" },
    { "<leader>ff", function() Snacks.picker.files() end, desc = "Files" },
    { "<leader>fg", function() Snacks.picker.grep() end, desc = "Search in files (Ctrl+Shift+F)" },
    { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Search word", mode = { "n", "x" } },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Open tabs" },
    { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
    { "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "Symbols (Ctrl+Shift+O)" },
    { "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Problems" },
    { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
    -- Git
    { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git status" },
    { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git log" },
    { "<leader>gf", function() Snacks.lazygit.log_file() end, desc = "Lazygit file log" },
    { "<leader>gw", function() Snacks.picker.git_branches() end, desc = "Switch branch" },
  },
}
