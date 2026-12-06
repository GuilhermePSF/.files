{
  config,
  pkgs,
  lib,
  inputs,
  my,
  ...
}:

let
  activeDesktops = my.desktops or [ (my.default.desktop or my.desktop or "hyprland") ];
  activeTerminals = (my.terminals or [ ]) ++ [ (my.default.terminal or my.terminal or "ghostty") ];
  activeBrowsers = (my.browsers or [ ]) ++ [ (my.default.browser or my.browser or "brave") ];

  browserMap = {
    "brave" = "brave-browser.desktop";
    "firefox" = "firefox.desktop";
    "chromium" = "chromium-browser.desktop";
    "zen" = "zen-beta.desktop";
    "zen-beta" = "zen-beta.desktop";
  };
  defaultBrowser = my.default.browser or my.browser or "brave";
  defaultBrowserDesktop = browserMap.${defaultBrowser} or "${defaultBrowser}.desktop";
in
{
  home.username = my.username;
  home.homeDirectory = my.homeDirectory;
  home.stateVersion = "26.05";
  home.enableNixpkgsReleaseCheck = false;
  stylix.enableReleaseChecks = false;
  stylix.targets.gtksourceview.enable = false;

  # Enable desktop environments listed in my.desktops
  niriModule.enable = builtins.elem "niri" activeDesktops;
  hyprlandModule.enable = builtins.elem "hyprland" activeDesktops;
  waylandcraftModule.enable = builtins.elem "waylandcraft" activeDesktops;
  gnomeModule.enable = builtins.elem "gnome" activeDesktops;

  # Terminals (configured in config.nix: my.terminals)
  ghosttyModule.enable = builtins.elem "ghostty" activeTerminals;
  alacrittyModule.enable = builtins.elem "alacritty" activeTerminals;

  # Browsers (configured in config.nix: my.browsers)
  braveModule.enable = builtins.elem "brave" activeBrowsers;
  firefoxModule.enable = builtins.elem "firefox" activeBrowsers;
  zenModule.enable = builtins.elem "zen" activeBrowsers;

  # Applications with Custom Declarative Configurations
  gitModule.enable = true;
  obsidianModule.enable = true;
  zshModule.enable = true;
  fastfetchModule.enable = true;
  noctaliaModule.enable = true;
  vscodeModule.enable = true;
  zedModule.enable = true;
  nhModule.enable = true;
  spicetifyModule.enable = true;
  nautilusModule.enable = true;
  neovimModule.enable = true;
  kritaModule.enable = true;
  vesktopModule.enable = true;
  slackModule.enable = true;
  jetbrainsModule.enable = true;
  flatpakModule.enable = true;
  claudeCodeModule.enable = true;

  # System-wide MIME default associations (dynamically reflects default.browser)
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = [ defaultBrowserDesktop ];
      "x-scheme-handler/http" = [ defaultBrowserDesktop ];
      "x-scheme-handler/https" = [ defaultBrowserDesktop ];
      "x-scheme-handler/about" = [ defaultBrowserDesktop ];
      "x-scheme-handler/unknown" = [ defaultBrowserDesktop ];
      "application/xhtml+xml" = [ defaultBrowserDesktop ];
    };
  };

  # Restrict dead-key accents to Portuguese and map acute + c to cedilla (ç/Ç)
  home.file.".XCompose" = lib.mkIf (my.keyboard.portugueseAccentsOnly or false) {
    text = ''
    # Acute (á, é, í, ó, ú, ç)
    <dead_acute> <a> : "á" aacute
    <dead_acute> <A> : "Á" Aacute
    <dead_acute> <e> : "é" eacute
    <dead_acute> <E> : "É" Eacute
    <dead_acute> <i> : "í" iacute
    <dead_acute> <I> : "Í" Iacute
    <dead_acute> <o> : "ó" oacute
    <dead_acute> <O> : "Ó" Oacute
    <dead_acute> <u> : "ú" uacute
    <dead_acute> <U> : "Ú" Uacute
    <dead_acute> <c> : "ç" ccedilla
    <dead_acute> <C> : "Ç" Ccedilla
    <dead_acute> <space> : "'" apostrophe
    <dead_acute> <dead_acute> : "´" acute

    # Grave (à)
    <dead_grave> <a> : "à" agrave
    <dead_grave> <A> : "À" Agrave
    <dead_grave> <space> : "`" grave
    <dead_grave> <dead_grave> : "`" grave

    # Circumflex (â, ê, ô)
    <dead_circumflex> <a> : "â" acircumflex
    <dead_circumflex> <A> : "Â" Acircumflex
    <dead_circumflex> <e> : "ê" ecircumflex
    <dead_circumflex> <E> : "Ê" Ecircumflex
    <dead_circumflex> <o> : "ô" ocircumflex
    <dead_circumflex> <O> : "Ô" Ocircumflex
    <dead_circumflex> <space> : "^" asciicircum
    <dead_circumflex> <dead_circumflex> : "^" asciicircum

    # Tilde (ã, õ)
    <dead_tilde> <a> : "ã" atilde
    <dead_tilde> <A> : "Ã" Atilde
    <dead_tilde> <o> : "õ" otilde
    <dead_tilde> <O> : "Õ" Otilde
    <dead_tilde> <space> : "~" asciitilde
    <dead_tilde> <dead_tilde> : "~" asciitilde
    '';
  };

  imports = [
    # Desktops & Window Managers (Configured)
    ./homeModules/gnome
    ./homeModules/hyprland
    ./homeModules/waylandcraft
    ./homeModules/niri

    # Terminals (Configured)
    ./homeModules/ghostty
    ./homeModules/alacritty

    # Browsers (Configured)
    ./homeModules/brave
    ./homeModules/firefox
    ./homeModules/zen

    # Shell & System Integration (Configured)
    ./homeModules/zsh
    ./homeModules/git
    ./homeModules/fastfetch
    ./homeModules/noctalia
    ./homeModules/nh
    ./homeModules/spicetify

    # Editors & IDEs (Configured)
    ./homeModules/neovim
    ./homeModules/vscode
    ./homeModules/zed
    ./homeModules/jetbrains

    # Applications with Dotfiles/Theme Configuration (Configured)
    ./homeModules/obsidian
    ./homeModules/nautilus
    ./homeModules/krita
    ./homeModules/vesktop
    ./homeModules/slack
    ./homeModules/flatpak
    ./homeModules/claude-code

    # External Home Manager modules
    inputs.zed-extensions.homeManagerModules.default
  ];
}


