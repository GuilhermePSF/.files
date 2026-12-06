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


