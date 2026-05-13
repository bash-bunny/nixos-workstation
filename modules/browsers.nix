{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    # --- DAILY / GENERAL INVESTIGATION BROWSER ---
    # Firefox with hardened settings for general case research
    firefox

    # --- TOR BROWSER ---
    # For dark web investigations and high-anonymity OSINT
    tor-browser
  ];

  # --- FIREFOX HARDENING VIA POLICIES ---
  # These are enforced at system level - the investigator cannot change them
  programs.firefox = {
    enable = true;
    policies = {
      # Disable telemetry - investigation queries must not leak to Mozilla
      DisableTelemetry = true;
      DisableFirefoxStudies = true;

      # Disable Pocket, sponsored content, and other phone-home features
      DisablePocket = true;
      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        ImproveSuggest = false;
        Locked = true;
      };

      # Disable password saving - credentials belong in a password manager
      PasswordManagerEnabled = false;
      OfferToSaveLogins = false;

      # Disable autofill - prevent form data from leaking
      DisableFormHistory = true;

      # Clear all browsing data on shutdown
      SanitizeOnShutdown = {
        Cache = true;
        Cookies = true;
        Downloads = true;
        FormData = true;
        History = true;
        Sessions = true;
        SiteSettings = true;
        OfflineApps = true;
        Locked = true;
      };

      Preferences = {
        # Disable WebRTC peer connection - prevents real IP leak through STUN
        "media.peerconnection.enabled" = {
          Value = false;
          Status = "locked";    # Investigator cannot re-enable this
        };
        
        # Disable geolocation
        "geo.enabled" = {
          Value = false;
          Status = "locked";
        };

        # DNS over HTTPs disabled - we handle encrypted DNS at system level
        # Enabling DoH here would bypass our dnscrypt-proxy2 and its logging control
        "network.trr.mode" = {
          Value = 5;
          Status = "locked";
        };

        # Disable prefetching - prevents the browser from making connections
        # to domains the investigator has not explicited visited
        "network.prefetch-next" = {
          Value = false;
          Status = "locked";
        };
        "network.dns.disablePrefetch" = {
          Value = true;
          Status = "locked";
        };

        # Disable search suggestions entirely - prevents queries leaking
        "browser.search.suggest.enabled" = {
          Value = false;
          Status = "locked";
        };
      };

      # Homepage - about:blank, no leaking queries on startup
      Homepage = {
        URL = "about:blank";
        Locked = true;
        StartPage = "none";
      };

      # Disable default browser check
      DontCheckDefaultBrowser = true;

      # Disable aute-update - updates comes through nixos
      DisableAppUpdate = true;
    };
  };
}
