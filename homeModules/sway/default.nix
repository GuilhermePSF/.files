{
  pkgs,
  lib,
  config,
  my,
  ...
}:

let
  terminal = my.default.terminal or my.terminal or "ghostty";
  browser = my.default.browser or my.browser or "brave";
  altBrowser = if browser == "brave" then "firefox" else "brave";
  altTerminal = if terminal == "ghostty" then "alacritty" else "ghostty";
  kbLayout = my.keyboard.layout or "us";
  kbVariant = my.keyboard.variant or "altgr-intl";

  wallpaperFile = "${config.home.homeDirectory}/.background-image";

  cursorName = config.stylix.cursor.name;
  cursorPackage = config.stylix.cursor.package;
  cursorSize = config.stylix.cursor.size;

  workspaces = builtins.genList (x: x + 1) 10;
  workspaceBinds = builtins.concatStringsSep "\n" (
    map (
      i:
      let
        key = if i == 10 then 0 else i;
      in
      ''
        bindsym $mod+${toString key} workspace number ${toString i}
        bindsym $mod+Shift+${toString key} move container to workspace number ${toString i}
      ''
    ) workspaces
  );

  noctalia = action: cmd: "noctalia-shell ipc call \"${action}\" \"${cmd}\"";
  toast =
    title: body: icon:
    "noctalia-shell ipc call toast send '{\"title\":\"${title}\",\"body\":\"${body}\",\"icon\":\"${icon}\",\"duration\":1500}'";
in
{
  options.swayModule.enable = lib.mkEnableOption "Enable Sway Module";

  config = lib.mkIf config.swayModule.enable {
    home.packages = with pkgs; [
      brightnessctl
      grim
      slurp
      swappy
      swaybg
      gpu-screen-recorder
      cursorPackage
      wl-gammarelay-rs
      nwg-displays
    ];

    xdg.dataFile."icons/${cursorName}".source = "${cursorPackage}/share/icons/${cursorName}";

    xdg.configFile."sway/config".text = ''
      set $mod Mod4
      set $term ${terminal}
      set $browser ${browser}
      set $alt_term ${altTerminal}
      set $alt_browser ${altBrowser}

      output * scale 1
      output eDP-1 resolution 1920x1200@60Hz position 0,0

      focus_follows_mouse yes
      focus_on_window_activation focus

      default_border pixel 2
      gaps inner 1
      gaps outer 3

      input type:keyboard {
        xkb_layout ${kbLayout}
        ${lib.optionalString (kbVariant != null && kbVariant != "") "xkb_variant ${kbVariant}"}
      }

      input type:touchpad {
        natural_scroll enabled
        tap enabled
        dwt disabled
      }

      for_window [class="^GLFW$"] floating enable
      for_window [app_id="^GLFW$"] floating enable
      for_window [class="^$"] floating enable
      for_window [app_id="^$"] floating enable
      for_window [class="^jetbrains-.*$"] floating enable, sticky enable

      floating_modifier $mod normal

      bindsym $mod+q kill
      bindsym $mod+Shift+q exec swaymsg exit
      bindsym $mod+f fullscreen toggle
      bindsym $mod+v floating toggle
      bindsym $mod+t split toggle; exec ${toast "Tiling" "Layout orientation toggled" "media-record"}

      bindsym $mod+Return exec $term
      bindsym $mod+Shift+Return exec $alt_term
      bindsym $mod+b exec $browser
      bindsym $mod+Shift+b exec $alt_browser
      bindsym $mod+e exec nautilus
      bindsym $mod+space exec ${noctalia "launcher" "toggle"}
      bindsym $mod+Shift+e exec ${noctalia "sessionMenu" "toggle"}
      bindsym $mod+Ctrl+l exec ${noctalia "lockScreen" "lock"}

      bindsym $mod+Shift+s exec grim -g "$(slurp)" - | swappy -f -

      bindsym $mod+Shift+m exec busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Brightness d 1.0
      bindsym $mod+Shift+n exec busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Brightness d 0.3

      bindsym $mod+h focus left
      bindsym $mod+l focus right
      bindsym $mod+k focus up
      bindsym $mod+j focus down

      bindsym $mod+Shift+h move left
      bindsym $mod+Shift+l move right
      bindsym $mod+Shift+k move up
      bindsym $mod+Shift+j move down

      bindsym $mod+Mod1+j move workspace to output down
      bindsym $mod+Mod1+k move workspace to output up
      bindsym $mod+Mod1+h move workspace to output left
      bindsym $mod+Mod1+l move workspace to output right
      bindsym $mod+Mod1+Down move workspace to output down
      bindsym $mod+Mod1+Up move workspace to output up
      bindsym $mod+Mod1+Left move workspace to output left
      bindsym $mod+Mod1+Right move workspace to output right

      bindsym --locked XF86AudioPlay exec ${noctalia "media" "playPause"}
      bindsym --locked XF86AudioNext exec ${noctalia "media" "next"}
      bindsym --locked XF86AudioPrev exec ${noctalia "media" "previous"}

      bindsym --locked --repeat XF86AudioRaiseVolume exec ${noctalia "volume" "increase"}
      bindsym --locked --repeat XF86AudioLowerVolume exec ${noctalia "volume" "decrease"}
      bindsym --locked --repeat XF86AudioMute exec ${noctalia "volume" "muteOutput"}
      bindsym --locked --repeat XF86AudioMicMute exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

      bindsym --locked --repeat XF86MonBrightnessUp exec ${noctalia "brightness" "increase"}
      bindsym --locked --repeat XF86MonBrightnessDown exec ${noctalia "brightness" "decrease"}

      bindswitch --locked lid:on exec ${noctalia "sessionMenu" "lockAndSuspend"}

      ${workspaceBinds}

      exec_always --no-startup-id swaybg -i ${wallpaperFile} -m fill
      exec_always --no-startup-id wl-gammarelay-rs run
      exec_always --no-startup-id swaymsg seat seat0 xcursor_theme ${cursorName} ${toString cursorSize}
      exec_always --no-startup-id wl-paste --type text --watch cliphist store
      exec_always --no-startup-id wl-paste --type image --watch cliphist store
      exec_always --no-startup-id noctalia-shell
    '';

    home.sessionVariables = {
      XCURSOR_THEME = cursorName;
      XCURSOR_SIZE = toString cursorSize;
      XDG_CURRENT_DESKTOP = "sway";
      XDG_SESSION_TYPE = "wayland";
      XDG_SESSION_DESKTOP = "sway";
    };
  };
}
