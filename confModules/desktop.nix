{ pkgs, lib, my, ... }:

let
  activeDesktops = my.desktops or [ (my.default.desktop or my.desktop or "hyprland") ];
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

  services.xserver.desktopManager.gnome.enable = builtins.elem "gnome" activeDesktops;

  services.displayManager.ly.enable = true;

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

  # Virtualisation
  virtualisation.libvirtd.enable = true;
  virtualisation.docker.enable = true;
  virtualisation.docker.package = pkgs.docker_29;

  # Wireshark
  programs.wireshark.enable = true;
  programs.wireshark.package = pkgs.wireshark;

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

