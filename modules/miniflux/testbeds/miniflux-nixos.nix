{ pkgs, ... }:
let
  host = "127.0.0.1";
  port = 8080;

  package = pkgs.wrapFirefox pkgs.firefox-unwrapped {
    extraPolicies.OverrideFirstRunPage = "http://${host}:${toString port}";
  };
in
{
  stylix.testbed.ui.application = {
    name = "firefox";
    inherit package;
  };

  programs.firefox = {
    enable = true;
    inherit package;
  };

  services.miniflux = {
    enable = true;

    # No administrator is created, so the testbed opens on the themed
    # login page.
    config = {
      CREATE_ADMIN = 0;
      LISTEN_ADDR = "${host}:${toString port}";
    };
  };
}
