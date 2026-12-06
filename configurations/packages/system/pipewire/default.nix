{ config, pkgs, ...}:

{
    # pw-jack replaces the deprecated services.pipewire.jack.enable;
    # run JACK apps with `pw-jack <app>`.
    environment.systemPackages = [ pkgs.pavucontrol pkgs.pipewire.jack ];

    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };

}
