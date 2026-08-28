{
  pkgs,
  lib,
  config,
  my,
  ...
}:

{
  options.gitModule.enable = lib.mkEnableOption "Enable Git Module";

  config = lib.mkIf config.gitModule.enable {
    programs.git = {
      enable = true;

      settings = {
        user = {
          name = my.git.name;
          email = my.git.email;
        };

        init.defaultBranch = "main";
      };
    };
  };
}

