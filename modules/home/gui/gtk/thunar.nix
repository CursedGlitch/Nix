{ ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ ▀█▀ █ █    ▀█▀ █ █ █ █ █▀▄█ █▀█ █▀█
# ▓░█  ▓░ ▓▀▄     ▓░ █▀▓ █ ▓ █  ▓ █▀▓ ▓▀▄
# ▀▀▀  ▀  ▀ ▀     ▀  ▀ ▀ ▀▀▀ ▀  ▀ ▀ ▀ ▀ ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  palette = import ../../palette.nix;
in

{
  gtk.gtk3.extraCss = ''
    window.thunar,
    window.thunar.background {
        background-color: ${palette.bg};
        color: ${palette.fg};
    }

    window.thunar menubar,
    window.thunar .menubar {
        background-color: ${palette.bg_dark};
        color: ${palette.fg_muted};
        border: none;
        box-shadow: none;
    }

    window.thunar menubar > menuitem,
    window.thunar .menubar > menuitem {
        color: ${palette.fg_muted};
    }

    window.thunar menubar > menuitem:hover,
    window.thunar .menubar > menuitem:hover {
        background-color: ${palette.selection};
        color: ${palette.fg};
    }

    window.thunar menubar > menuitem:disabled,
    window.thunar .menubar > menuitem:disabled {
        color: ${palette.comment};
    }

    # ── Toolbar ── 
    window.thunar toolbar,
    window.thunar .toolbar,
    window.thunar .primary-toolbar,
    window.thunar headerbar,
    window.thunar .headerbar {
        background-color: ${palette.bg_dark};
        background-image: none;
        color: ${palette.fg};
        border: none;
        border-bottom: 1px solid ${palette.surface};
        box-shadow: none;
    }

    window.thunar toolbar button,
    window.thunar .toolbar button,
    window.thunar headerbar button,
    window.thunar .headerbar button {
        background-color: transparent;
        background-image: none;
        color: ${palette.fg};
        border: none;
        box-shadow: none;
        text-shadow: none;
    }

    window.thunar toolbar button:hover,
    window.thunar .toolbar button:hover,
    window.thunar headerbar button:hover,
    window.thunar .headerbar button:hover {
        background-color: ${palette.bg_highlight};
        color: ${palette.blue};
    }

    window.thunar toolbar button:active,
    window.thunar toolbar button:checked,
    window.thunar .toolbar button:active,
    window.thunar .toolbar button:checked,
    window.thunar headerbar button:active,
    window.thunar headerbar button:checked {
        background-color: ${palette.selection};
        color: ${palette.blue};
    }

    window.thunar toolbar button:disabled,
    window.thunar .toolbar button:disabled {
        color: ${palette.comment};
    }

    window.thunar toolbar entry,
    window.thunar .toolbar entry {
        background-color: ${palette.bg_alt};
        background-image: none;
        color: ${palette.fg};
        caret-color: ${palette.blue};
        border: none;
        box-shadow: inset 0 0 0 1px ${palette.surface};
    }

    window.thunar toolbar entry:focus,
    window.thunar .toolbar entry:focus {
        background-color: ${palette.bg_alt};
        box-shadow: inset 0 0 0 2px ${palette.blue};
    }

    window.thunar toolbar entry image,
    window.thunar .toolbar entry image {
        color: ${palette.fg_muted};
    }

    window.thunar entry selection,
    window.thunar entry selection:focus {
        background-color: ${palette.selection_alt};
        color: ${palette.fg};
    }

    /* ── Sidebar ── */
    window.thunar .sidebar,
    window.thunar scrolledwindow.frame.sidebar,
    window.thunar scrolledwindow.frame.sidebar.shortcuts-pane {
        background-color: ${palette.bg_dark};
        color: ${palette.fg};
        border: none;
        box-shadow: none;
    }

    window.thunar .sidebar treeview.view,
    window.thunar treeview.view.sidebar {
        background-color: transparent;
        color: ${palette.fg};
        border: none;
    }

    window.thunar .sidebar treeview.view:hover,
    window.thunar treeview.view.sidebar:hover {
        box-shadow: none;
    }

    window.thunar .sidebar treeview.view:selected,
    window.thunar .sidebar treeview.view:selected:focus,
    window.thunar treeview.view.sidebar:selected {
        background-color: ${palette.selection_alt};
        color: ${palette.fg};
    }

    /* ── Panel / separador ── */
    window.thunar paned > separator {
        background-color: ${palette.surface};
        background-image: none;
        border: none;
        min-width: 1px;
        min-height: 0px;
    }

    /* ── Vista de archivos ── */
    window.thunar .standard-view,
    window.thunar .standard-view.frame,
    window.thunar .standard-view.frame widget.view,
    window.thunar .standard-view.frame iconview.view,
    window.thunar .standard-view.frame treeview.view {
        background-color: ${palette.bg};
        color: ${palette.fg};
        border: none;
    }

    window.thunar .standard-view.frame widget.view:hover,
    window.thunar .standard-view.frame iconview.view:hover {
        background-color: ${palette.bg_highlight};
        color: ${palette.fg};
        box-shadow: none;
    }

    window.thunar .standard-view.frame widget.view:selected,
    window.thunar .standard-view.frame widget.view:selected:hover,
    window.thunar .standard-view.frame iconview.view:selected,
    window.thunar .standard-view.frame iconview.view:selected:hover {
        background-color: ${palette.selection_alt};
        color: ${palette.fg};
        box-shadow: none;
    }

    /* ── Barra de estado ── */
    window.thunar statusbar,
    window.thunar .statusbar {
        background-color: ${palette.bg_dark};
        color: ${palette.fg_muted};
        border: none;
        border-top: 1px solid ${palette.surface};
        box-shadow: none;
    }

    window.thunar statusbar label,
    window.thunar .statusbar label {
        color: ${palette.fg_muted};
    }

    /* ── Scrollbars ── */
    window.thunar scrollbar {
        background-color: transparent;
        border: none;
    }

    window.thunar scrollbar slider {
        background-color: ${palette.comment};
        border: none;
        box-shadow: none;
    }

    window.thunar scrollbar slider:hover {
        background-color: ${palette.fg_muted};
    }

    window.thunar scrollbar slider:active {
        background-color: ${palette.blue};
    }

    /* ── Menús contextuales y popovers ── */
    window.thunar menu,
    window.thunar popover.background {
        background-color: ${palette.bg_alt};
        color: ${palette.fg};
        border: 1px solid ${palette.surface};
    }

    window.thunar menu menuitem {
        color: ${palette.fg};
    }

    window.thunar menu menuitem:hover,
    window.thunar menu menuitem:active {
        background-color: ${palette.selection_alt};
        color: ${palette.fg};
    }

    window.thunar menu menuitem:disabled {
        color: ${palette.comment};
    }

    window.thunar menu menuitem accelerator {
        color: ${palette.fg_muted};
    }

    window.thunar menu separator {
        background-color: ${palette.surface};
        min-height: 1px;
    }
  '';
}
