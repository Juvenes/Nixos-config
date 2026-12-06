{ ... }:

{
    security.polkit.enable = true;
    services.fprintd.enable = true;
    security.pam.services.doas.fprintAuth = true;
    security.pam.services.login.fprintAuth = true;
    security.pam.services.hyprlock.fprintAuth = false;
}
