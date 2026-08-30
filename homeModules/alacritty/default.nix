{
  pkgs,
  lib,
  config,
  ...
}:

{
  options.alacrittyModule.enable = lib.mkEnableOption "Enable Alacritty Terminal Module";

  config = lib.mkIf config.alacrittyModule.enable {
    programs.alacritty = {
      enable = true;
      settings = {
        window = {
          padding = {
            x = 8;
            y = 8;
          };
          decorations = "none";
        };
      };
    };
  };
}
