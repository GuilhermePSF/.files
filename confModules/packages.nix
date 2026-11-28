{ pkgs, my, ... }:

{
  documentation = {
    enable = true;

    man = {
      enable = true;
      cache.enable = true;
    };

    dev.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # --- Core System & Shell Utilities ---
    wget
    git
    tree
    btop
    wl-clipboard
    bluez
    bluez-tools
    man-pages
    man-pages-posix
    usbutils
    pciutils

    # --- CLI Tools & Productivity ---
    ripgrep
    fd
    bat
    hyperfine
    watchexec
    entr
    exercism
    ngrok
    nixfmt
    poppler-utils
    unstable.antigravity-cli
    onlyoffice-desktopeditors

    # --- Compilers, Languages & Toolchains ---
    gcc
    gnumake
    pkg-config
    glib
    glib.dev
    valgrind
    clang-tools
    bear
    rust-bin.stable.latest.default
    python3
    python3Packages.uv
    python313Packages.scapy
    nodejs_22
    bun
    pnpm
    go
    gopls
    zig
    odin
    jdk21
    typst
    plantuml
    graphviz
    ghc
    lhs2tex
    (texlive.combine {
      inherit (texlive)
        scheme-medium
        stmaryrd
        polytable
        lazylist
        adjustbox
        footmisc
        bigfoot
        outlines
        titling
        paratype
        mathastext
        titlesec
        leading
        xypic
        circuitikz
        newtx
        varwidth;
    })

    # --- Media, Audio & Gaming Utilities ---
    mpv
    inkscape
    loupe
    qbittorrent
    pavucontrol
    crosspipe
    easyeffects
    steam-run
    mangohud
    protontricks
    gamescope
    cage
    xwayland-satellite
    libxkbcommon

    # --- Standalone Applications ---
    termius
    github-cli
    opencode
    seamly2d
    eduvpn-client
    prismlauncher
  ];

  nixpkgs.config.allowUnfree = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    openssl
    libxkbcommon
  ];

  services.openssh = {
    enable = true;
  };

  environment.pathsToLink = [
    "/include"
    "/lib/pkgconfig"
    "/share/pkgconfig"
  ];

  environment.variables = {
    NH_FLAKE = my.nixosConfig;
    NIXOS_OZONE_WL = "1";
    TERMINAL = my.default.terminal or my.terminal or "ghostty";
    BROWSER = my.default.browser or my.browser or "brave";
    DEFAULT_BROWSER = my.default.browser or my.browser or "brave";
    EDITOR = my.default.editor or my.editor or "nvim";
    TERM = "xterm-256color";
    PKG_CONFIG_PATH = "/run/current-system/sw/lib/pkgconfig:/run/current-system/sw/share/pkgconfig";
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}

