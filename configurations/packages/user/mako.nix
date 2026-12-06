{ pkgs, ... }:
{
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 5000;
    };
  };

  home.packages = [ pkgs.libnotify ];
}
