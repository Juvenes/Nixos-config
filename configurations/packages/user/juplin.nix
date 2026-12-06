{ config, pkgs, ... }:

{
  programs.joplin-desktop = {
    enable = true;
    package = pkgs.unstable.joplin-desktop;
    settings = {
      "sync.target" = 6;      # webdav
      "sync.interval" = 600;  # 10 minutes
      "sync.6.path" = "https://app.koofr.net/dav/Koofr/Joplin";
      "sync.6.username" = "besysadmin@odoo.com";
    };
  };
}
