{ ... }:

{
    services.fprintd.enable = true;
    systemd.services.fprintd = {
        wantedBy = [ "multi-user.target" ];
        serviceConfig.Type = "simple";
    };

    security.pam.services.doas.fprintAuth = true;
    security.pam.services.login.fprintAuth = true;
}
