{ pkgs, ... }:
# ========================================================================================================
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█     █ █ █▀▀     █▀▀ █▀█ █▀▄ █▀▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓     █ ▓ ▀▀▓     ▓░  █ ▓ █ ▓ ▓▀ 
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀     ▀▀  ▀▀▀     ▀▀▀ ▀▀▀ ▀▀  ▀▀▀
# ========================================================================================================
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [

        # Language & Specific Support 
        bbenoist.nix                            # Nix
        # Python
        ms-python.python
        ms-python.vscode-pylance
        ms-python.debugpy
        ms-python.vscode-python-environments
        # C / C++ & CMake
        ms-vscode.cpptools
        ms-vscode.cpptools-extension-pack
        ms-vscode.cpptools-themes
        ms-vscode.cmake-tools
        # Java
        vscjava.vscode-java-pack
        vscjava.vscode-java-debug
        vscjava.vscode-java-test
        vscjava.vscode-maven
        vscjava.vscode-gradle
        vscjava.vscode-project-manager
        redhat.java
        # PHP
        devsense.composer-php
        devsense.intelliphp-vscode
        devsense.phptools-vscode
        devsense.php-profiler
        damjancvetic.vscode-php-intellisense
        # Web & HTML/CSS
        ecmel.vscode-html-css
        pranayprakash.css-peek

        # Themes, Icons & Appearance 
        enkia.tokyo-night
        miguelsolorio.symbols
        miguelsolorio.fluent-icons

        # Utilities & Productivity 
        formulahendry.code-runner               # Code Runner
        formulahendry.auto-rename-tag           # Auto Rename Tag
        streetsidesoftware.code-spell-checker   # Code Spell Checker
        adpyke.codesnap                         # CodeSnap
        anseki.color-picker                     # Color Picker
        wallabyjs.console-ninja                 # Console Ninja
        usernamehw.errorlens                    # Error Lens
        kisstamas.image-preview                 # Image Preview
        oderwat.indent-rainbow                  # Indent Rainbow
        sirtori.indenticator                    # Indenticator
        ritwickdey.live-server                  # Live Server
        christian-kohler.path-intellisense      # Path Intellisense
        esbenp.prettier-vscode                  # Prettier
        mechatroner.rainbow-csv                 # Rainbow CSV
        rafamel.subtle-match-brackets           # Subtle Match Brackets

        # Containers & Remotes 
        ms-vscode-remote.vscode-remote-extensionpack
        ms-vscode-remote.remote-containers
      ];

      userSettings = {
        # Theme Settings
        "workbench.colorTheme" = "Tokyo Night";
        "workbench.iconTheme" = "symbols";
        "workbench.productIconTheme" = "fluent-icons";

        # Font Settings
        "editor.fontFamily" = "Hack Nerd Font";
        "editor.fontSize" = 20;
        "editor.cursorBlinking" = "expand";
        "editor.fontLigatures" = true;
        "editor.minimap.sectionHeaderFontSize" = 12;

        # Appareance UI Settings
        "workbench.sideBar.location" = "right";
        "workbench.editor.showTabs" = "single";
        "workbench.activityBar.location" = "top";
        "editor.minimap.autohide" = "scroll";
        "workbench.statusBar.visible" = false;
        "chat.viewSessions.enabled" = false;
        "chat.commandCenter.enabled" = false;
        "window.menuBarVisibility" = "compact";
        "window.commandCenter" = false;
        "window.titleBarStyle" = "custom";
        "workbench.tips.enabled" = false;
        "explorer.compactFolders" = false;
        "workbench.tree.indent" = 16;

        # Editor Settings
        "editor.scrollbar.vertical" = "hidden";
        "editor.overviewRulerBorder" = false;
        "editor.hideCursorInOverviewRuler" = true;
        "editor.guides.indentation" = false;
        "editor.formatOnSave" = true;
        "editor.linkedEditing" = true;
        "editor.bracketPairColorization.enabled" = true;
        "editor.guides.bracketPairs" = true;
        "editor.cursorSmoothCaretAnimation" = "on";
        "editor.lineNumbers" = "relative";
        "breadcrumbs.enabled" = false;
        "editor.glyphMargin" = false;

        # Terminal Settings
        "terminal.integrated.fontSize" = 20;
        "terminal.integrated.fontFamily" = "'Hack Nerd Font', Consolas, 'Courier New', monospace";
        "terminal.integrated.cursorBlinking" = true;
        "terminal.integrated.cursorStyle" = "underline";
        "terminal.integrated.defaultProfile.windows" = "PowerShell";

        # Color Customizations & Extensions Settings
        "workbench.colorCustomizations" = {
          "editorLineNumber.foreground" = "#a9b1d6";
          "editorLineNumber.activeForeground" = "#a9b1d6";
          "descriptionForeground" = "#a9b1d6";
        };
        "indenticator.width" = 0.1;
        "indenticator.color.dark" = "rgba(255,255,255,0.1)";
        "editor.matchBrackets" = "never";

        # Zen Mode
        "workbench.startupEditor" = "none";
        "zenMode.fullScreen" = true;
        "zenMode.hideActivityBar" = true;
        "zenMode.hideStatusBar" = true;
        "zenMode.silentNotifications" = true;
        "zenMode.centerLayout" = false;
        "zenMode.hideLineNumbers" = false;

        # Markdown & Extras
        "markdown.preview.fontSize" = 20;
        "window.autoDetectHighContrast" = false;
        "codesnap.backgroundColor" = "#1a1b26";
        "codesnap.showWindowControls" = false;
        "codesnap.showWindowTitle" = true;

        # Code Runner Settings
        "code-runner.runInTerminal" = true;
        "code-runner.executorMap" = {
          "javascript" = "node";
          "java" = "cd $dir; javac $fileName && java $fileNameWithoutExt";
          "c" = "cd $dir && gcc $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "zig" = "zig run";
          "cpp" = "cd $dir && g++ $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "objective-c" = "cd $dir && gcc -framework Cocoa $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "php" = "php";
          "python" = "python -u";
          "perl" = "perl";
          "perl6" = "perl6";
          "ruby" = "ruby";
          "go" = "go run";
          "lua" = "lua";
          "groovy" = "groovy";
          "powershell" = "powershell -ExecutionPolicy ByPass -File";
          "bat" = "cmd /c";
          "shellscript" = "bash";
          "fsharp" = "fsi";
          "csharp" = "scriptcs";
          "vbscript" = "cscript //Nologo";
          "typescript" = "ts-node";
          "coffeescript" = "coffee";
          "scala" = "scala";
          "swift" = "swift";
          "julia" = "julia";
          "crystal" = "crystal";
          "ocaml" = "ocaml";
          "r" = "Rscript";
          "applescript" = "osascript";
          "clojure" = "lein exec";
          "haxe" = "haxe --cwd $dirWithoutTrailingSlash --run $fileNameWithoutExt";
          "rust" = "cd $dir && rustc $fileName && ./$fileNameWithoutExt";
          "racket" = "racket";
          "scheme" = "csi -script";
          "ahk" = "autohotkey";
          "autoit" = "autoit3";
          "dart" = "dart";
          "pascal" = "cd $dir && fpc $fileName && ./$fileNameWithoutExt";
          "d" = "cd $dir && dmd $fileName && ./$fileNameWithoutExt";
          "haskell" = "runghc";
          "nim" = "nim compile --verbosity:0 --hints:off --run";
          "lisp" = "sbcl --script";
          "kit" = "kitc --run";
          "v" = "v run";
          "sass" = "sass --style expanded";
          "scss" = "scss --style expanded";
          "less" = "cd $dir && lessc $fileName $fileNameWithoutExt.css";
          "FortranFreeForm" = "cd $dir && gfortran $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "fortran-modern" = "cd $dir && gfortran $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "fortran_fixed-form" = "cd $dir && gfortran $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "fortran" = "cd $dir && gfortran $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt";
          "sml" = "cd $dir && sml $fileName";
          "mojo" = "mojo run";
          "erlang" = "escript";
          "spwn" = "spwn build";
          "pkl" = "cd $dir && pkl eval -f yaml $fileName -o $fileNameWithoutExt.yaml";
          "gleam" = "gleam run -m $fileNameWithoutExt";
        };

        # Security and Misc
        "security.workspace.trust.untrustedFiles" = "open";
        "jdk.telemetry.enabled" = false;
        "workbench.layoutControl.enabled" = false;
        "explorer.confirmDelete" = false;
        "console-ninja.featureSet" = "Community";
      };
    };
  };
}
