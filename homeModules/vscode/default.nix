{
  pkgs,
  lib,
  config,
  ...
}:

let
  vscodeSettings = {
    # ==========================================================
    # Appearance
    # ==========================================================
    "workbench.colorTheme" = "One Dark Pro Flat";
    "workbench.iconTheme" = "material-icon-theme";

    "window.titleBarStyle" = "custom";
    "window.customTitleBarVisibility" = "never";
    "window.menuBarVisibility" = "hidden";
    "window.commandCenter" = false;
    "workbench.statusBar.visible" = false;

    "workbench.sideBar.location" = "right";
    "workbench.activityBar.location" = "hidden";
    "workbench.secondarySideBar.defaultVisibility" = "hidden";

    "breadcrumbs.enabled" = false;
    "editor.minimap.enabled" = false;
    "editor.stickyScroll.enabled" = false;

    "workbench.editor.empty.hint" = "hidden";
    "workbench.layoutControl.enabled" = false;

    # ==========================================================
    # Editor
    # ==========================================================
    "editor.fontFamily" = "FiraCode Nerd Font Mono";
    "editor.fontLigatures" = true;

    "editor.defaultFormatter" = "esbenp.prettier-vscode";
    "editor.formatOnSave" = true;
    "editor.formatOnPaste" = true;

    "editor.largeFileOptimizations" = false;
    "editor.unicodeHighlight.invisibleCharacters" = false;

    "diffEditor.ignoreTrimWhitespace" = false;

    # ==========================================================
    # Explorer
    # ==========================================================
    "explorer.confirmDragAndDrop" = false;
    "workbench.editor.closeOnFileDelete" = true;
    "workbench.tree.indent" = 20;

    # ==========================================================
    # Files
    # ==========================================================
    "files.autoSave" = "afterDelay";

    "files.associations" = {
      "*.md" = "markdown";
      "*.puml" = "diagram-plantuml";
      "*.plantuml" = "diagram-plantuml";
      "*.pu" = "diagram-plantuml";
      "*.iuml" = "diagram-plantuml";
      "*.wsd" = "diagram-plantuml";
      "*.tex" = "latex";
      "*.lhs" = "literate haskell";
    };

    # ==========================================================
    # Terminal
    # ==========================================================
    "terminal.integrated.fontLigatures.enabled" = true;

    # ==========================================================
    # Formatting
    # ==========================================================
    "prettier.singleQuote" = true;
    "prettier.trailingComma" = "all";

    "[jsonc]" = {
      "editor.defaultFormatter" = "esbenp.prettier-vscode";
    };

    "[c]" = {
      "editor.defaultFormatter" = "llvm-vs-code-extensions.vscode-clangd";
    };

    # ==========================================================
    # Language Support
    # ==========================================================
    "clangd.arguments" = [
      "--background-index"
      "--clang-tidy"
      "--completion-style=detailed"
      "--header-insertion=iwyu"
    ];
    "clangd.fallbackFlags" = [
      "-Wall"
      "-Wextra"
      "-I/run/current-system/sw/include/glib-2.0"
      "-I/run/current-system/sw/lib/glib-2.0/include"
    ];

    "javascript.updateImportsOnFileMove.enabled" = "always";
    "typescript.updateImportsOnFileMove.enabled" = "always";

    "zig.zls.enabled" = "on";
    "svg.preview.mode" = "svg";

    "go.alternateTools" = {
      "go" = "${pkgs.go}/bin/go";
      "gopls" = "${pkgs.gopls}/bin/gopls";
    };
    "go.toolsManagement.autoUpdate" = false;
    "go.toolsManagement.checkForUpdates" = "off";

    # ==========================================================
    # Markdown
    # ==========================================================
    "markdown.preview.openMarkdownLinks" = "inPreview";

    "workbench.editorAssociations" = {
      "*.copilotmd" = "vscode.markdown.preview.editor";
      "*.md" = "markdown.preview.editor";
      "*.db" = "default";
    };

    # ==========================================================
    # Copilot
    # ==========================================================
    "github.copilot.enable" = {
      "*" = true;
      "plaintext" = false;
      "markdown" = false;
      "scminput" = false;
      "c" = true;
    };

    "github.copilot.nextEditSuggestions.enabled" = true;

    # ==========================================================
    # Misc
    # ==========================================================
    "http.systemCertificatesNode" = true;
    "vim.active" = false;

    "extensions.autoUpdate" = false;
    "extensions.autoCheckUpdates" = true;

    # ==========================================================
    # Spell Checker
    # ==========================================================
    "cSpell.userWords" = [
      "autoresize"
      "commenters"
      "echarts"
      "favourites"
      "Yari"
    ];

    # ==========================================================
    # PlantUML
    # ==========================================================
    "plantuml.command" = "${pkgs.plantuml}/bin/plantuml";
    "plantuml.jar" = "${pkgs.plantuml}/lib/plantuml.jar";
    "plantuml.java" = "${pkgs.jdk21}/bin/java";
    "plantuml.previewAutoUpdate" = true;
    "plantuml.previewSnapIndicators" = true;
    "plantuml.exportFormat" = "svg";

    "[diagram-plantuml]" = {
      "editor.wordWrap" = "on";
    };

    # ==========================================================
    # LaTeX Workshop
    # ==========================================================
    "latex-workshop.view.pdf.viewer" = "tab";
    "latex-workshop.view.pdf.ref.viewer" = "tab";
    "latex-workshop.view.pdf.internal.synctex.keybinding" = "double-click";
    "latex-workshop.latex.autoBuild.run" = "onFileChange";
    "latex-workshop.latex.autoBuild.interval" = 1000;
    "latex-workshop.latex.autoClean.run" = "onBuilt";
    "latex-workshop.latex.clean.subfolder.enabled" = true;
    "latex-workshop.latex.clean.fileTypes" = [
      "*.aux"
      "*.bbl"
      "*.blg"
      "*.idx"
      "*.ind"
      "*.lof"
      "*.lot"
      "*.out"
      "*.toc"
      "*.acn"
      "*.acr"
      "*.alg"
      "*.glg"
      "*.glo"
      "*.gls"
      "*.ist"
      "*.fls"
      "*.log"
      "*.fdb_latexmk"
      "*.snm"
      "*.nav"
      "*.vrb"
      "*.synctex.gz"
    ];
    "latex-workshop.intellisense.package.enabled" = true;
    "latex-workshop.hover.preview.enabled" = true;
    "latex-workshop.message.error.show" = false;
    "latex-workshop.message.warning.show" = false;

    "latex-workshop.latex.recipes" = [
      {
        name = "latexmk";
        tools = [ "latexmk" ];
      }
      {
        name = "lhs2TeX -> pdflatex (quick)";
        tools = [
          "lhs2TeX"
          "pdflatex"
        ];
      }
      {
        name = "lhs2TeX -> pdflatex (full)";
        tools = [
          "lhs2TeX"
          "pdflatex"
          "bibtex"
          "makeindex"
          "pdflatex"
          "pdflatex"
        ];
      }
      {
        name = "make quick";
        tools = [ "make quick" ];
      }
      {
        name = "make full";
        tools = [ "make full" ];
      }
    ];

    "latex-workshop.latex.tools" = [
      {
        name = "latexmk";
        command = "latexmk";
        args = [
          "-synctex=1"
          "-interaction=nonstopmode"
          "-file-line-error"
          "-pdf"
          "-outdir=%OUTDIR%"
          "%DOC%"
        ];
        env = {};
      }
      {
        name = "lhs2TeX";
        command = "lhs2TeX";
        args = [
          "-o"
          "%DOCFILE%.tex"
          "%DOCFILE%.lhs"
        ];
        env = {};
      }
      {
        name = "pdflatex";
        command = "pdflatex";
        args = [
          "-synctex=1"
          "-interaction=nonstopmode"
          "-file-line-error"
          "%DOCFILE%.tex"
        ];
        env = {};
      }
      {
        name = "bibtex";
        command = "bibtex";
        args = [
          "%DOCFILE%"
        ];
        env = {};
      }
      {
        name = "makeindex";
        command = "makeindex";
        args = [
          "%DOCFILE%"
        ];
        env = {};
      }
      {
        name = "make quick";
        command = "make";
        args = [ "quick" ];
        env = {};
      }
      {
        name = "make full";
        command = "make";
        args = [ "full" ];
        env = {};
      }
    ];

    "[latex]" = {
      "editor.wordWrap" = "on";
      "editor.quickSuggestions" = {
        "other" = true;
        "comments" = false;
        "strings" = true;
      };
    };

    "[literate haskell]" = {
      "editor.wordWrap" = "on";
    };
  };

  # Extensions available directly from nixpkgs' vscode-extensions set.
  nixpkgsExtensions = with pkgs.vscode-extensions; [
    # --- Copilot ---
    github.copilot
    github.copilot-chat

    # --- C/C++ ---
    llvm-vs-code-extensions.vscode-clangd

    # --- Python ---
    ms-python.debugpy
    ms-python.python
    ms-python.vscode-pylance

    # --- Remote Development ---
    ms-azuretools.vscode-docker
    ms-vscode-remote.remote-ssh

    # --- Java (fixes JDK path errors) ---
    redhat.java
    vscjava.vscode-gradle
    vscjava.vscode-java-debug
    vscjava.vscode-java-dependency
    vscjava.vscode-java-pack
    vscjava.vscode-java-test
    vscjava.vscode-maven

    # --- Other Compiled Languages ---
    danielgavin.ols
    golang.go
    haskell.haskell
    justusadam.language-haskell
    rust-lang.rust-analyzer
    ziglang.vscode-zig

    # --- Tools ---
    eamodio.gitlens
    jnoortheen.nix-ide
    usernamehw.errorlens

    # --- Documentation & Typesetting ---
    jebbs.plantuml
    james-yu.latex-workshop
  ];

  # Extensions only available via the community marketplace overlay
  # (nix-vscode-extensions or similar), not packaged in nixpkgs proper.
  marketplaceExtensions = with pkgs.vscode-marketplace; [
    # --- Formatting / Git / JS-Web Tools ---
    bradlc.vscode-tailwindcss
    dbaeumer.vscode-eslint
    esbenp.prettier-vscode
    mhutchie.git-graph
    pkief.material-icon-theme
    ritwickdey.liveserver
    vue.volar

    # --- Language-Specific Tools ---
    jakebecker.elixir-ls
    dtoplak.vscode-glsllint
    slevesque.shader

    # --- Misc / File-Type Tools ---
    caponetto.vscode-diff-viewer
    guilhermepsf23.livevue-sigil-highlighting
    jock.svg
    mechatroner.rainbow-csv
    myriad-dreamin.tinymist
    pfwobcke.vscode-ttf
    phoenixframework.phoenix
    plibither8.remove-comments
    twxs.cmake
    zhuangtongfa.material-theme

    # --- Build Tools ---
    ms-vscode.makefile-tools
  ];
in

{
  options.vscodeModule.enable = lib.mkEnableOption "Enable VSCode module";

  config = lib.mkIf config.vscodeModule.enable {

    stylix.targets.vscode.enable = false;

    programs.vscode = {
      enable = true;
      mutableExtensionsDir = false;

      # STILL CANT FIGURE OUT HOW TO REMOVE THE FOCKING TITLE BAR DECORATIONS
      package =
        (pkgs.symlinkJoin {
          name = "vscode-no-decorations";
          paths = [ pkgs.vscode ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/code \
              --unset NIXOS_OZONE_WL \
              --add-flags "--ozone-platform-hint=auto" \
              --add-flags "--disable-features=WaylandWindowDecorations" \
              --add-flags "--enable-wayland-ime=true" \
              --add-flags "--wayland-text-input-version=3"
          '';
        })
        // {
          inherit (pkgs.vscode) pname version;
        };

      profiles.default = {
        userSettings = vscodeSettings;
        extensions = nixpkgsExtensions ++ marketplaceExtensions;
        keybindings = [
          {
            key = "alt+x";
            command = "editor.action.inlineSuggest.toggle";
          }
        ];
      };
    };

    home.file = {
      ".config/Code/User/snippets/nix.json".text = builtins.toJSON {
        "Nix Shell (Zsh)" = {
          "prefix" = "nixzsh";
          "body" = [
            "{ pkgs ? import <nixpkgs> {} }:"
            ""
            "pkgs.mkShell {"
            "  nativeBuildInputs = with pkgs; ["
            "    $1"
            "  ];"
            ""
            "  # Automatically swap to zsh"
            "  shellHook = ''"
            "    exec zsh"
            "  '';"
            "}"
          ];
          "description" = "Create a nix shell that opens zsh directly";
        };
      };
    };

    xdg.configFile."clangd/config.yaml".text = ''
      CompileFlags:
        Add:
          - -I/run/current-system/sw/include/glib-2.0
          - -I/run/current-system/sw/lib/glib-2.0/include

      Diagnostics:
        UnusedIncludes: None
    '';
  };
}
