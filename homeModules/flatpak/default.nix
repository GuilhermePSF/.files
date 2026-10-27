{
  lib,
  config,
  inputs,
  ...
}:

{
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  options.flatpakModule = {
    enable = lib.mkEnableOption "Enable Flatpak Module";

    packages = lib.mkOption {
      type = lib.types.listOf (lib.types.either lib.types.str lib.types.attrs);
      default = [ ];
      description = "Additional Flatpak packages to install.";
    };
  };

  config = lib.mkIf config.flatpakModule.enable {
    services.flatpak = {
      enable = true;
      packages = [
        "sh.ppy.osu"
      ] ++ config.flatpakModule.packages;
    };
  };
}
