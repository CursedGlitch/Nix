-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█    █▀█ ▀█▀ █
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓    █ ▓  ▓░ ▓░
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀    ▀▀▀ ▀▀▀ ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, oil = pcall(require, "oil")
if not status_ok then
  return
end

-- ── Initialize ──
oil.setup({
  default_file_explorer = true,
  columns = { "icon" },
  view_options = { show_hidden = true },
  delete_to_trash = true,
  skip_confirm_for_simple_edits = true,
})

vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>", { desc = "Open file explorer (Oil)" })
