{
  # ==========================
  # MANAGER CONFIGURATION
  # ==========================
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

  # ==========================
  # PREVIEW CONFIGURATION
  # ==========================
  preview = {
    wrap = "yes";
    tab_size = 2;
    max_width = 1000;
    max_height = 1000;
    cache = true;
    image_filter = "lanczos3";
    image_quality = 75;
  };

  # ==========================
  # SPOT / QUICK VIEW SETTINGS
  # ==========================
  spot = {
    tbl_width = 60;
    image_method = "auto";
  };

  # ==========================
  # OPENERS & ACTIONS
  # ==========================
  opener = {
    # Edit text and configuration files using Neovim 
    edit = [
      { run = "nvim \"$@\""; block = true; desc = "Editar con Neovim"; }
    ];
    open = [
      { run = "zathura %s"; orphan = true; desc = "Open PDF Files Zathura"; }
      { run = "qview %s"; orphan = true; desc = "Open Image Files QView"; }
    ];
  };

  # ==========================
  # OPEN RULES
  # ==========================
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

  # ==========================
  # CONFIRMATION DIALOGS
  # ==========================
  confirm = {
    # Require confirmation before moving items to trash
    trash = true;
    # Do not require extra confirmation prompts when quitting the application
    quit = false;
  };

  # ==========================
  # GENERAL SETTINGS
  # ==========================
  general = {
    # Enable automatic directory contents monitoring and updating
    update_watch = true;
    # Set cache and data cleanup interval in hours
    cleanup_interval = 24;
  };

  # ==========================
  # BACKGROUND TASKS
  # ==========================
  tasks = {
    micro_workers = 10;
    macro_workers = 25;
    bizarre_retry = 3;
  };

  # ==========================
  # WHICH-KEY MENU SETTINGS
  # ==========================
  which = {
    sort_by = "none";
    sort_sensitive = false;
    sort_reverse = false;
  };

  # ==========================
  # INPUT PROMPT SETTINGS
  # ==========================
  input = {
    cursor_shape = "block";
  };
}
