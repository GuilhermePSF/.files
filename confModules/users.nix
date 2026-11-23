{ pkgs, my, ... }:

{
  users.users.${my.username} = {
    shell = pkgs.zsh;
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "lp"
      "libvirtd"
      "wireshark"
      "docker"
      "lpadmin"
    ];
    ignoreShellProgramCheck = true;
  };

  nix.settings.trusted-users = [
    "root"
    my.username
  ];

  programs.zsh = {
    enable = true;
    shellInit = ''
      if [ "$ZDOTDIR" = "${my.homeDirectory}/.config/nvim" ]; then
        export ZDOTDIR="${my.homeDirectory}/.config/zsh"
      fi
    '';
  };
}
