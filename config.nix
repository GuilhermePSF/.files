# This is the central configuration file.
# All user-specific settings should be defined here.

rec {
  # User Configuration
  #
  # Replace with your own username and home directory path.
  username = "gui";
  homeDirectory = "/home/${username}";

  # Desktop Environments to install and configure (can enable multiple)
  # Options: "hyprland", "niri", "gnome", "waylandcraft"
  desktops = [
    "hyprland"
    "niri"
    "waylandcraft"
  ];
  defaultDesktop = "hyprland";

  # Terminals to install and configure (can enable multiple)
  # Options: "ghostty", "alacritty"
  terminals = [
    "ghostty"
    "alacritty"
  ];

  # Browsers to install and configure (can enable multiple)
  # Options: "brave", "firefox", "zen"
  browsers = [
    "brave"
    "firefox"
    "zen"
  ];

  # Default Applications (used across MIME types, shell env, keybindings)
  default = {
    terminal = "ghostty"; # Primary terminal (e.g. "ghostty", "alacritty")
    browser = "zen"; # Primary browser (e.g. "brave", "firefox", "zen")
    editor = "nvim"; # Primary editor (e.g. "nvim", "zed", "code")
    desktop = defaultDesktop;
  };

  # Direct shortcuts/aliases
  desktop = defaultDesktop;
  terminal = default.terminal;
  browser = default.browser;
  editor = default.editor;

  # Git Configuration
  #
  # Used for git commits.
  git = {
    name = "GuilhermePSF";
    email = "guilhermepsf23@gmail.com";
  };

  # NixOS Configuration
  nixosConfig = "${homeDirectory}/nixos-config";

  # Keyboard Configuration
  #
  # XKB layout/variant and Compose accent behavior.
  keyboard = {
    layout = "us";
    variant = "altgr-intl";
    portugueseAccentsOnly = true; # Restrict dead-key accents to Portuguese & map acute + c to ç/Ç
  };

  # Obsidian Configuration
  obsidianVault = "GUIs Vault";
  obsidianVaultId = "guilhermesVault";
}
