-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █▀▀ ▀█▀ ▀█▀ █▀▀ ▀█▀ █▀▀ █▀▄█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    ▓░█  ▓░  ▓░ ▀▀▓  ▓░ ▓░█ █  ▓ ▀▀▓
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀▀ ▀▀▀  ▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀ 
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, gitsigns = pcall(require, "gitsigns")
if not status_ok then
  return
end

-- ── Initialize ── 
gitsigns.setup({
  signs = {
    add          = { text = "▎" }, 
    change       = { text = "▎" }, 
    delete       = { text = "▏" }, 
    topdelete    = { text = "▏" }, 
    changedelete = { text = "▎" }, 
    untracked    = { text = "▎" }, 
  },
  current_line_blame = false,
  on_attach = function(bufnr)
    -- Retrieve the loaded gitsigns module table
    local gs = package.loaded.gitsigns
    -- Local helper function to create buffer-local keymaps with a description
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    -- ── Git Hunk Management Keymaps ──
    map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
    map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
    map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
    map("n", "<leader>gR", gs.reset_buffer, "Reset buffer")
    map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
    map("n", "<leader>gd", gs.diffthis, "Diff this")
    map("n", "<leader>gb", function()
      gs.blame_line({ full = true })
    end, "Blame line")
    map("n", "<leader>gt", gs.toggle_current_line_blame, "Toggle line blame")
    map("n", "<leader>gu", gs.undo_stage_hunk, "Undo stage hunk")
    map("n", "<leader>gD", function()
      gs.diffthis("HEAD")
    end, "Diff against HEAD")
    map("n", "<leader>gq", function()
      gs.setqflist("all")
    end, "Hunks to quickfix")

    -- ── Hunk Navigation Keymaps ──
    -- Jump to next git hunk, or fallback to standard diff navigation
    map("n", "]c", function()
      if vim.wo.diff then
        vim.cmd("normal! ]c")
      else
        gs.nav_hunk("next")
      end
    end, "Next hunk")
    -- Jump to previous git hunk, or fallback to standard diff navigation 
    map("n", "[c", function()
      if vim.wo.diff then
        vim.cmd("normal! [c")
      else
        gs.nav_hunk("prev")
      end
    end, "Previous hunk")

    -- ── Visual Mode Keymaps ──
    -- Stage the selected lines 
    map("v", "<leader>gs", function()
      gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Stage selection")
    -- Reset/discard the selected lines 
    map("v", "<leader>gr", function()
      gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Reset selection")
  end,
})
