{ ... }:
let
  ublock = "uBlock0@raymondhill.net";
  # darkreader = "addon@darkreader.org";
  sidebery = "{3c078156-979c-498b-8990-85f7987dd929}";
  darkTheme = "{7cbdf3df-936d-4b13-811f-320bf981f801}";
  onepassword = "{d634138d-c276-4fc8-924b-40a0ea21d284}";

  # toolbar button ids are the extension id, lowercased with @ . { } replaced by _
  ublockButton = "ublock0_raymondhill_net-browser-action";
  # darkreaderButton = "addon_darkreader_org-browser-action";
  sideberyButton = "_3c078156-979c-498b-8990-85f7987dd929_-browser-action";
  onePasswordButton = "_d634138d-c276-4fc8-924b-40a0ea21d284_-browser-action";

  amo = slug: {
    installation_mode = "force_installed";
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
  };
in
{
  programs.librewolf = {
    enable = true;
    # LibreWolf keeps its profiles in the XDG config dir; the module's default
    # is the legacy ~/.librewolf, which the browser no longer reads
    configPath = ".config/librewolf/librewolf";

    # shown under about:policies
    policies.ExtensionSettings = {
      ${ublock} = amo "ublock-origin";
      # ${darkreader} = amo "darkreader";
      ${sidebery} = amo "sidebery";
      ${darkTheme} = amo "nicedarktheme";
      ${onepassword} = amo "1password-x-password-manager";
    };

    profiles.maarten = {
      settings = {
        # load chrome/userChrome.css and userContent.css
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        # theme and look
        "extensions.activeThemeID" = darkTheme;
        "ui.systemUsesDarkTheme" = 1;
        "browser.uidensity" = 1; # compact
        "browser.newtabpage.activity-stream.hideLogo" = true;

        # vertical tabs in Sidebery's sidebar panel, the native strip hidden
        "sidebar.verticalTabs" = true;
        "sidebar.visibility" = "hide-sidebar";
        "sidebar.main.tools" = "history,passwords,${sidebery}";

        # toolbar
        "browser.toolbars.bookmarks.visibility" = "never";
        "extensions.unifiedExtensions.button.always_visible" = false;
        # pinned: toolbar changes made in the UI revert on the next start
        "browser.uiCustomization.state" = {
          placements = {
            widget-overflow-fixed-list = [ ];
            unified-extensions-area = [ ];
            nav-bar = [
              "back-button"
              "forward-button"
              "stop-reload-button"
              "customizableui-special-spring1"
              "vertical-spacer"
              "urlbar-container"
              "customizableui-special-spring2"
              "fxa-toolbar-menu-button"
              "reset-pbm-toolbar-button"
              "unified-extensions-button"
	      sideberyButton
              ublockButton
	      onePasswordButton

              "smartwindow-group-tabs-button"
              "ai-window-toggle"
            ];
            toolbar-menubar = [ "menubar-items" ];
            TabsToolbar = [ ];
            vertical-tabs = [ "tabbrowser-tabs" ];
            PersonalToolbar = [ "personal-bookmarks" ];
          };
          seen = [
            "reset-pbm-toolbar-button"
            "developer-button"
            "screenshot-button"
            ublockButton
            sideberyButton
          ];
          dirtyAreaCache = [
            "nav-bar"
            "TabsToolbar"
            "vertical-tabs"
            "toolbar-menubar"
            "PersonalToolbar"
            "unified-extensions-area"
          ];
          currentVersion = 28;
          newElementCount = 5;
        };

        # behaviour
        "browser.translations.automaticallyPopup" = false;
        "devtools.chrome.enabled" = true; # browser toolbox, for working on userChrome.css

        # privacy
        "browser.contentblocking.category" = "strict";
        # LibreWolf clears history, cookies and storage on close by default
        "privacy.sanitize.sanitizeOnShutdown" = false;
        "privacy.history.custom" = true;
        # LibreWolf turns this on; under it pages read back randomised canvas
        # pixels, so images sent through WhatsApp Web arrive as stripes
        "privacy.resistFingerprinting" = false;
      };

      userChrome = ''
        #TabsToolbar { display: none !important; }
        #sidebar-panel-header { display: none !important; }
        #sidebar-box { padding-inline-start: 0px !important; }

        * { border-radius: 0px !important; }
      '';

      userContent = ''
      '';
    };
  };
}
