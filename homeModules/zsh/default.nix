{
  pkgs,
  lib,
  config,
  my,
  ...
}:

let
  aliases = import ./aliases.nix { inherit my; };
in
{
  options.zshModule.enable = lib.mkEnableOption "Enable Zsh Module";

  config = lib.mkIf config.zshModule.enable {

    home.packages = with pkgs; [
      # --- System / Shell Tools ---
      eza # Better ls
      chafa # Image viewer
      gdu # Disk usage
      wl-clipboard # Wayland clipboard tool

      # --- Dependencies for specific Aliases ---
      xrandr
    ];

    programs.zsh = {
      enable = true;
      dotDir = ".config/nvim";
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      # Import the aliases file
      shellAliases = aliases.shellAliases;

      # Environment Variables
      sessionVariables = {
        LANG = "en_US.UTF-8";
        EDITOR = my.default.editor or my.editor or "nvim";
        SUDO_EDITOR = my.default.editor or my.editor or "nvim";
        BROWSER = my.default.browser or my.browser or "brave";
        DEFAULT_BROWSER = my.default.browser or my.browser or "brave";
        TERMINAL = my.default.terminal or my.terminal or "ghostty";

        # History Settings
        HISTFILESIZE = "100000000000";
        SAVEHIST = "5000000";
        HISTSIZE = "5000000";
        HIST_STAMPS = "dd-mm-yyyy";

        # Elixir History
        ERL_AFLAGS = "-kernel shell_history enabled -kernel shell_history_file_bytes 4096000";
      };

      oh-my-zsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [
          "git"
          "colored-man-pages"
          "command-not-found"
        ];
      };

      initContent = ''
        ${pkgs.fastfetch}/bin/fastfetch

        # Ensure ~/.local/bin (uv tool installs) is always in PATH
        export PATH="$HOME/.local/bin:$PATH"

        eval "$(direnv hook zsh)"

        # --- Custom Functions ---
        ce() { cd "$@" && code . && exit; }
        co() { cd "$@" && nautilus . > /dev/null 2>&1 & disown; }
        nix-shell() { command nix-shell "$@" --run "exec zsh" }
        nix-dev() { command nix develop "''${@:-path:.}" --command "zsh" }
      '';
    };

    programs.bash.enable = false;

    home.file.".bashrc" = {
      text = "";
      force = true;
    };

    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableZshIntegration = true;
      options = [ "--cmd cd" ];
    };

    programs.direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
