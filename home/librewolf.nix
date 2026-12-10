{pkgs, ...}: {
  programs.librewolf = {
    enable = true;
    configPath = ".librewolf";
    profiles.byte = {
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "signon.rememberSignons" = true;
        "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = true;
      };

      userChrome = ''
        * { border-radius: 0px !important; }
      '';
      extensions = {
        force = true;
        packages = with pkgs.nur.repos.rycee.firefox-addons; [
          darkreader
          refined-github
          sidebery
          stylus
          ublock-origin
        ];
      };
    };
  };
}
