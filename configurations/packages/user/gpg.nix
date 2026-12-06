{ pkgs, ... }:

{
    programs.gpg.enable = true;
    programs.rclone.enable= true;
    services.gpg-agent = {
        enable = true;
        enableBashIntegration = true;
        pinentry.package = pkgs.pinentry-curses;
    };
}
