# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀      ▓ ▓ █▀█ ▀▀█ ▀█▀
# ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█      ▀█▀ █▀▓ ▓▀▀  ▓░
# ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀       ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # ── Manager Configuration ──
  manager = {
    show_hidden = true;
    show_symlink = true;
    sort_by = "natural";
    sort_sensitive = true;
    sort_dir_first = true;
    sort_reverse = false;
    ratio = [ 1 4 3 ];
    scrolloff = 5;
    mouse_events = [ "click" "scroll" ];
    linemode = "size";
  };

  # ── Preview Configuration ──
  preview = {
    wrap = "yes";
    tab_size = 2;
    max_width = 1000;
    max_height = 1000;
    cache = true;
    image_filter = "lanczos3";
    image_quality = 75;
  };

  # ── Spot / Quick View ── 
  spot = {
    tbl_width = 60;
    image_method = "auto";
  };

  # ── Openers & Actions ──
  opener = { 
    edit = [
      { run = "nvim \"$@\""; block = true; desc = "Editar con Neovim"; }
    ];
    open = [
      { run = "zathura %s"; orphan = true; desc = "Open PDF Files Zathura"; }
      { run = "qview %s"; orphan = true; desc = "Open Image Files QView"; }
    ];
  };

  # ── Open Rules ──
  open = {
    rules = [
      { mime = "application/pdf"; use = "open"; }
      { url = "*.pdf"; use = "open"; }
      { mime = "image/*"; use = "open"; }
      { mime = "text/*"; use = "edit"; }
      { url = "*.nix"; use = "edit"; }
      { url = "*.md"; use = "edit"; }
      { url = "*"; use = "open"; }
    ];
  };

  # ── Confirmation Dialogs ──
  confirm = {
    trash = true;
    quit = false;
  };

  # ── General ──
  general = {
    update_watch = true;
    cleanup_interval = 24;
  };

  # ── BACKGROUND Tasks ──
  tasks = {
    micro_workers = 10;
    macro_workers = 25;
    bizarre_retry = 3;
  };

  # ── Which-Key Menu ──
  which = {
    sort_by = "none";
    sort_sensitive = false;
    sort_reverse = false;
  };

  # ── Input Prompt ── 
  input = {
    cursor_shape = "block";
  };
}
