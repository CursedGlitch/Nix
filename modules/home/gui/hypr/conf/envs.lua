-- ───────────────────────────────────────────────────────────────────────────────────────────────────
-- █▀▀ █▀▄█ █ █ █▀▀
-- ▓▀  █  ▓ █ ▓ ▀▀▓
-- ▀▀▀ ▀  ▀ ▀▀  ▀▀▀
-- ───────────────────────────────────────────────────────────────────────────────────────────────────

-- ── Cursor & Icons ──
hl.env("XCURSOR_SIZE", "30")
hl.env("HYPRCURSOR_SIZE", "30")
hl.env("XCURSOR_THEME", "catppuccin-mocha-dark-cursors")
hl.env("GTK_ICON_THEME", "Tela-circle-black")

-- ── NVIDIA / Wayland ──
hl.env("NVD_BACKEND", "direct")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("MOZ_DISABLE_RDD_SANDBOX", "1")

-- ── Wayland / Electron Scaling & Performance ──
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("NIXOS_OZONE_WL", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("SDL_VIDEODRIVER", "wayland")

-- ── QT ──
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
