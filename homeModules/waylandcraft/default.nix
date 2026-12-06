{
  pkgs,
  lib,
  config,
  ...
}:

let
  waylandcraftJar = pkgs.fetchurl {
    url = "https://github.com/EVV1E/waylandcraft/releases/download/v2.1.0/waylandcraft-v2.1.0.jar";
    hash = "sha256-jMR2DESpj8FlLLUBM6TZoNr7i0QTEb1bkZlMqfjFzdo=";
  };

  waylandcraftPlay = pkgs.writeShellApplication {
    name = "waylandcraft-play";
    runtimeInputs = with pkgs; [
      prismlauncher
      gamescope
      cage
    ];
    text = ''
      export XDG_CURRENT_DESKTOP="Waylandcraft"
      export XDG_SESSION_DESKTOP="Waylandcraft"
      export XDG_SESSION_TYPE="wayland"
      export __GL_THREADED_OPTIMIZATIONS=0

      MOD_FILE="${waylandcraftJar}"
      for inst in "Waylandcraft" "waylandcraft" "1.21.2" "Vanilla++"; do
        mods_dir="$HOME/.local/share/PrismLauncher/instances/$inst/minecraft/mods"
        if [ -d "$mods_dir" ] && [ ! -f "$mods_dir/waylandcraft-v2.1.0.jar" ]; then
          cp "$MOD_FILE" "$mods_dir/waylandcraft-v2.1.0.jar" || true
        fi
      done

      INSTANCE=""
      for inst in "Waylandcraft" "waylandcraft" "1.21.2" "Vanilla++"; do
        if [ -d "$HOME/.local/share/PrismLauncher/instances/$inst" ]; then
          INSTANCE="$inst"
          break
        fi
      done

      if [ -n "$INSTANCE" ]; then
        LAUNCH_CMD=("prismlauncher" "-l" "$INSTANCE")
      else
        LAUNCH_CMD=("prismlauncher")
      fi

      if [ -n "''${WAYLAND_DISPLAY:-}" ] || [ -n "''${DISPLAY:-}" ]; then
        exec "''${LAUNCH_CMD[@]}"
      elif command -v gamescope >/dev/null 2>&1; then
        exec gamescope --backend drm -f -- "''${LAUNCH_CMD[@]}"
      elif command -v cage >/dev/null 2>&1; then
        exec cage -- "''${LAUNCH_CMD[@]}"
      else
        exec "''${LAUNCH_CMD[@]}"
      fi
    '';
  };
in
{
  options.waylandcraftModule.enable = lib.mkEnableOption "Enable Waylandcraft Home Module";

  config = lib.mkIf config.waylandcraftModule.enable {
    home.packages = [ waylandcraftPlay ];

    xdg.desktopEntries.waylandcraft = {
      name = "Waylandcraft";
      genericName = "Minecraft Wayland Session Launcher";
      comment = "Launch PrismLauncher prepared for Waylandcraft";
      exec = "${waylandcraftPlay}/bin/waylandcraft-play";
      terminal = false;
      categories = [
        "Game"
        "Utility"
      ];
    };
  };
}
