{ pkgs, lib, my, ... }:

let
  activeDesktops = my.desktops or [ (my.default.desktop or my.desktop or "hyprland") ];

  waylandcraftSession =
    let
      waylandcraftJar = pkgs.fetchurl {
        url = "https://github.com/EVV1E/waylandcraft/releases/download/v2.1.0/waylandcraft-v2.1.0.jar";
        hash = "sha256-jMR2DESpj8FlLLUBM6TZoNr7i0QTEb1bkZlMqfjFzdo=";
      };

      waylandcraftScript = pkgs.writeShellApplication {
        name = "waylandcraft-session";
        runtimeInputs = with pkgs; [
          prismlauncher
          gamescope
          cage
          xwayland-satellite
          libxkbcommon
        ];
        text = ''
          export XDG_CURRENT_DESKTOP="Waylandcraft"
          export XDG_SESSION_DESKTOP="Waylandcraft"
          export XDG_SESSION_TYPE="wayland"
          export __GL_THREADED_OPTIMIZATIONS=0

          # Auto-link or copy waylandcraft mod to PrismLauncher instance mods if it exists
          MOD_FILE="${waylandcraftJar}"
          for inst in "Waylandcraft" "waylandcraft" "1.21.2" "Vanilla++"; do
            mods_dir="$HOME/.local/share/PrismLauncher/instances/$inst/minecraft/mods"
            if [ -d "$mods_dir" ] && [ ! -f "$mods_dir/waylandcraft-v2.1.0.jar" ]; then
              cp "$MOD_FILE" "$mods_dir/waylandcraft-v2.1.0.jar" || true
            fi
          done

          # Check if an instance exists to launch directly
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
    pkgs.runCommand "waylandcraft-session-package" {
      passthru.providedSessions = [ "waylandcraft" ];
    } ''
      mkdir -p $out/bin $out/share/wayland-sessions
      ln -s ${waylandcraftScript}/bin/waylandcraft-session $out/bin/waylandcraft-session
      cat > $out/share/wayland-sessions/waylandcraft.desktop <<EOF
      [Desktop Entry]
      Name=Waylandcraft
      Comment=Wayland Compositor in Minecraft
      Exec=$out/bin/waylandcraft-session
      Type=Application
      DesktopNames=Waylandcraft
      Keywords=wayland;compositor;minecraft;
      EOF
    '';
in
{
  hardware.graphics.enable = true;

  programs.hyprland = {
    enable = builtins.elem "hyprland" activeDesktops;
    xwayland.enable = true;
    withUWSM = true;
  };

  programs.niri = {
    enable = builtins.elem "niri" activeDesktops;
    package = pkgs.niri;
  };

  services.desktopManager.gnome.enable = builtins.elem "gnome" activeDesktops;

  services.displayManager.ly.enable = true;

  services.displayManager.sessionPackages = lib.optionals (builtins.elem "waylandcraft" activeDesktops) [
    waylandcraftSession
  ];

  environment.systemPackages = lib.optionals (builtins.elem "waylandcraft" activeDesktops) [
    waylandcraftSession
  ];

  # Trackpad settings
  services.libinput.touchpad.disableWhileTyping = false;

  # Portals
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common.default = "*";
  };

  programs.dconf.enable = true;

  # Flatpak
  services.flatpak.enable = true;

  # Fingerprint & Security
  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id.indexOf("net.reactivated.fprint.") == 0 &&
          subject.local && subject.active) {
        return polkit.Result.YES;
      }
    });

    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.login1.power-off" ||
           action.id == "org.freedesktop.login1.power-off-multiple-sessions" ||
           action.id == "org.freedesktop.login1.reboot" ||
           action.id == "org.freedesktop.login1.reboot-multiple-sessions") &&
          subject.isInGroup("users")) {
        return polkit.Result.AUTH_ADMIN;
      }
    });
  '';

  services.fprintd.enable = true;
  services.fprintd.tod.enable = true;
  services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix;

  security.pam.services.sudo.text = ''
    auth sufficient pam_fprintd.so timeout=5
    auth sufficient pam_unix.so try_first_pass nullok
    auth required pam_deny.so
    account required pam_unix.so
    session required pam_unix.so
  '';
}

