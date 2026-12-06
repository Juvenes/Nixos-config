{ ... }:

{
    security.polkit.enable = true;
    services.fprintd.enable = true;
    security.pam.services.login.fprdintAuth = false;
    security.pam.services.doas.fprintAuth = true;
    security.pam.services.login.fprintAuth = true;
}
