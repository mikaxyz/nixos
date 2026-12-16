{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.firefox;
in
{
  options.my.firefox = {
    slim = lib.mkEnableOption "slimmed-down Firefox config for low-spec hardware";
  };

  config = {
    programs.firefox = {
      enable = true;
      configPath = ".config/mozilla/firefox";

      policies = {
        DisableTelemetry = true;
        DisablePocket = true;
        DisableFirefoxStudies = true;
        DisableSetDesktopBackground = true;
        NoDefaultBookmarks = true;

        GenerativeAI = {
          Enabled = false;
          Locked = true;
        };

        ExtensionSettings = {
          "uBlock0@raymondhill.net" = {
            install_url = "https://mozilla.org";
            installation_mode = "force_installed";
          };
        };
      };

      profiles.default = {
        id = 0;
        name = "default";
        isDefault = true;

        settings = lib.mkMerge [
          {
            "media.autoplay.default" = 5;
          }

          # Slim settings (Only applied when my.firefox.slim = true)
          (lib.mkIf cfg.slim {
            "dom.ipc.processCount" = 2;
            "browser.tabs.unloadOnLowMemory" = true;
            "network.prefetch-next" = false;
            "network.dns.disablePrefetch" = true;
            "network.predictor.enabled" = false;
            "network.http.speculative-parallel-limit" = 0;
            "browser.urlbar.speculativeConnect.enabled" = false;
            "browser.sessionhistory.max_total_viewers" = 1;
            "toolkit.cosmeticAnimations.enabled" = false;
            "ui.prefersReducedMotion" = 1;
            "reader.parse-on-load.enabled" = false;
          })
        ];
      };
    };
  };
}
