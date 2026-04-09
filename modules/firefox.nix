{pkgs, ...}: {
  services.static-web-server = {
    enable = true;
    root = "${../lib/served}";
  };

  programs.firefox = {
    enable = true;
    package = pkgs.firefox;
    languagePacks = [
      "de"
      "en-US"
    ];
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisableProfileRefresh = true;
      DontCheckDefaultBrowser = true;
      DisablePocket = true;
      DisableFirefoxAccounts = true;
      DisableAccounts = true;
      TranslateEnabled = false;
      SkipTermsOfUse = true; # Is this legal? I hope so...
      LocalNetworkAccess.Enabled = false;
      PictureInPicture.Enabled = false;
      ExtensionSettings = let
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
      in {
        "*".installation_mode = "blocked";

        "uBlock0@raymondhill.net" = {
          install_url = moz "ublock-origin";
          installation_mode = "force_installed";
        };
        "user-agent-switcher@ninetailed.ninja" = {
          install_url = moz "uaswitcher";
          installation_mode = "force_installed";
        };
        "youtube-for-tv@pauljako.de" = {
          install_url = "file://${../lib/youtube-for-tv.xpi}";
          installation_mode = "force_installed";
        };
        "firefoxbeta@tampermonkey.net" = {
          install_url = "https://www.tampermonkey.net/xpi/firefox-current-beta.xpi";
          installation_mode = "force_installed";
        };
      };
      "3rdparty" = {
        Extensions = {
          "firefoxbeta@tampermonkey.net" = {
            jsonImport = [
              {
                hash = "1:114b2780c9d71ca1042ae4ac78811a3c21b6f55d049d30bf4d9c3d6901f4437c";
                url = "http://localhost:8787/tampermonkey.json";
                haltOnError = true;
                installAsSystemScripts = false;
              }
            ];
          };
        };
      };
      Preferences = {
        "dom.allow_scripts_to_close_windows" = {
          Value = true;
          Status = "locked";
        };
        "browser.sessionstore.resume_from_crash" = {
          Value = false;
          Status = "locked";
        };
      };
      Permissions = {
        Autoplay = {
          Default = "allow-audio-video";
        };
      };
    };
  };
}
