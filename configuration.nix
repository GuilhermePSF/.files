{
  pkgs,
  ...
}:

{
  imports = [
    ./confModules/boot.nix
    ./confModules/networking.nix
    ./confModules/desktop.nix
    ./confModules/audio.nix
    ./confModules/users.nix
    ./confModules/packages.nix
    ./confModules/virtualization.nix
    ./confModules/stylix
  ];

  stylixModule.enable = true;

  zramSwap.enable = true;

  hardware.xpadneo.enable = true;

  time.timeZone = "Europe/Lisbon";
  system.stateVersion = "25.11";
}
