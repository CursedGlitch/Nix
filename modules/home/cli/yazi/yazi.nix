# ────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ █▀█ █▀▄█ █▀▀ ▀█▀ █▀▀      ▓ ▓ █▀█ ▀▀█ ▀█▀
# ▓░  █ ▓ █  ▓ ▓▀   ▓░ ▓░█      ▀█▀ █▀▓ ▓▀▀  ▓░
# ▀▀▀ ▀▀▀ ▀  ▀ ▀   ▀▀▀ ▀▀▀       ▀  ▀ ▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  mgr = {
    show_hidden = true;
    show_symlink = true;
    sort_by = "natural";
    sort_sensitive = true;
    sort_dir_first = true;
    sort_reverse = false;
    ratio = [ 1 4 3 ];
    scrolloff = 5;
    mouse_events = [ "click" "scroll" "drag" ];
    linemode = "size";
  };

  # ── Preview ──
  preview = {
    wrap = "yes";
    tab_size = 2;
    max_width = 1000;
    max_height = 1000;
    cache = true;
    image_delay = 30;
    image_filter = "lanczos3";
    image_quality = 75;
  };

  # ── Openers ──
  opener = {
    edit = [
      { run = "nvim %s"; block = true; desc = "Editar con Neovim"; }
    ];
    zathura = [
      { run = "zathura %s"; orphan = true; desc = "Abrir PDF con Zathura"; }
    ];
    qview = [
      { run = "qview %s"; orphan = true; desc = "Abrir imagen con qView"; }
    ];
  };

  # ── Open Rules ──
  open.prepend_rules = [
    { mime = "application/pdf"; use = "zathura"; }
    { mime = "image/*"; use = "qview"; }
    { mime = "text/*"; use = "edit"; }
    { mime = "application/{json,ndjson,javascript,xml,toml,yaml}"; use = "edit"; }
    { url = "*.{nix,lua,md,sh,fish,py,rs,js,ts,go,c,h,toml,yaml,yml,conf,ini}"; use = "edit"; }
  ];

  # ── Backgrounds ──
  tasks = {
    process_workers = 5;
    preload_workers = 4;
    image_alloc = 1073741824; 
  };

  # ── Which-Key Menu ──
  which = {
    sort_by = "none";
    sort_sensitive = false;
    sort_reverse = false;
  };

  # ── Input Prompt ──
  input = {
    cursor_blink = false;
  };
}
