-- Git: gitsigns (tanda di gutter + stage per bagian), diffview (Source Control ala VS Code)
-- lazygit (UI git lengkap) dipanggil lewat snacks.nvim: <leader>gg
return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false,          -- toggle dengan <leader>gB
      current_line_blame_opts = { delay = 400 },
      on_attach = function(buf)
        local gs = require("gitsigns")
        local map = function(mode, l, r, d) vim.keymap.set(mode, l, r, { buffer = buf, desc = d }) end
        local sel = function() return { vim.fn.line("."), vim.fn.line("v") } end

        -- Navigasi perubahan
        map("n", "]h", function() gs.nav_hunk("next") end, "Next change")
        map("n", "[h", function() gs.nav_hunk("prev") end, "Prev change")

        -- Stage / revert (bisa per blok atau seleksi)
        map("n", "<leader>ga", gs.stage_hunk, "Stage/unstage change")
        map("v", "<leader>ga", function() gs.stage_hunk(sel()) end, "Stage selection")
        map("n", "<leader>gA", gs.stage_buffer, "Stage file")
        map("n", "<leader>gr", gs.reset_hunk, "Revert change")
        map("v", "<leader>gr", function() gs.reset_hunk(sel()) end, "Revert selection")
        map("n", "<leader>gR", gs.reset_buffer, "Revert file")

        -- Lihat
        map("n", "<leader>gp", gs.preview_hunk, "Preview change")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
        map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")

        -- Text object: vih / dih = pilih / hapus blok perubahan
        map({ "o", "x" }, "ih", gs.select_hunk, "Change block")
      end,
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      {
        "<leader>gd",
        function()
          if require("diffview.lib").get_current_view() then
            vim.cmd("DiffviewClose")
          else
            vim.cmd("DiffviewOpen")
          end
        end,
        desc = "Source Control / diff (toggle)",
      },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Branch history" },
      { "<leader>gm", "<cmd>DiffviewOpen origin/HEAD...HEAD --imply-local<cr>", desc = "Diff vs main (review PR)" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = { merge_tool = { layout = "diff3_mixed" } },  -- tampilan resolve conflict
    },
  },
}
