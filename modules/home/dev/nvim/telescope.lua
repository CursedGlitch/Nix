-- ────────────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀█ █   █ █ █▀▀ ▀█▀ █▀▄█      ▀█▀ █▀▀ █   █▀▀ █▀▀ █▀▀ █▀█ █▀█ █▀▀
-- ▓▀  ▓░  █ ▓ ▓░█  ▓░ █  ▓       ▓░ ▓▀  ▓░  ▓▀  ▀▀▓ ▓░  █ ▓ ▓▀  ▓▀ 
-- ▀   ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀  ▀       ▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀   ▀▀▀
-- ────────────────────────────────────────────────────────────────────────────────────────────────────────

local status_ok, telescope = pcall(require, "telescope")
if not status_ok then return end

telescope.setup({
  defaults = {
    prompt_prefix = " ",
    selection_caret = " ",
    path_display = { "smart" },
    mappings = {
      i = {
        ["<C-j>"] = "move_selection_next",
        ["<C-k>"] = "move_selection_previous",
        ["<C-q>"] = "send_to_qflist",
      },
    },
  },
})

-- Aerial integration                  
pcall(telescope.load_extension, "aerial")
