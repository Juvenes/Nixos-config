{ pkgs, ...}:

{
    programs.niri.enable = true;

    environment.systemPackages = [
        pkgs.egl-wayland
        pkgs.xwayland-satellite   # X11 apps under niri
    ];

    services.logind.settings.Login = {
        HandleLidSwitchExternalPower = "ignore";
        HandleLidSwitchDocked = "ignore";
    };
}
