{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  imports = [
    (inputs.zen-browser.homeModules.default or inputs.zen-browser.homeModules.beta)
  ];

  options.zenModule.enable = lib.mkEnableOption "Enable Zen Browser Module";

  config = lib.mkIf config.zenModule.enable {
    stylix.targets.zen-browser.profileNames = [ "default" ];

    programs.zen-browser = {
      enable = true;

      policies = {
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableFirefoxAccounts = false;
        DisableFormHistory = true;
        OfferToSaveLogins = false;
        PasswordManagerEnabled = false;
        HttpsOnlyMode = "force_enabled";
        SearchSuggestEnabled = false;
        EnableTrackingProtection = {
          Value = true;
          Locked = false;
          Cryptomining = true;
          Fingerprinting = true;
        };
        ExtensionSettings = {
          "uBlock0@raymondhill.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          };
          "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          };
          "sponsorBlocker@ajay.app" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
          };
        };
      };

      profiles.default = {
        id = 0;
        name = "default";
        isDefault = true;

        settings = {
          "browser.startup.homepage" = "about:blank";
          "browser.startup.page" = 3; # restore previous session
          "browser.newtabpage.enabled" = false;
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;
          "privacy.donotrackheader.enabled" = true;
          "privacy.fingerprintingProtection" = true;
          "dom.security.https_only_mode" = true;
          "gfx.webrender.all" = true;
          "media.ffmpeg.vaapi.enabled" = true;
          "browser.tabs.inTitlebar" = 0;
          "ui.systemUsesDarkTheme" = 1;
          "browser.theme.dark-private-windows" = true;
          "layout.css.prefers-color-scheme.content-override" = 0;
          "browser.shell.checkDefaultBrowser" = false;
          "browser.disableResetPrompt" = true;
          "browser.aboutwelcome.enabled" = false;
          "extensions.pocket.enabled" = false;
          "identity.fxaccounts.enabled" = true;
          "zen.view.compact.hide-tabbar" = true;
        };
      };
    };

    # Provide a 'zen' wrapper binary pointing to 'zen-beta'
    home.packages = [
      (pkgs.writeShellScriptBin "zen" ''exec zen-beta "$@"'')
    ];
  };
}
