{ pkgs, settings, ... }:

{
    imports = [
        ./hardware/work-hardware-configuration.nix
        ./packages/system/fingerprint.nix
    ];

    networking.hostName = settings.hostname;
    boot.kernelParams = [ "iommu=soft" ];

    boot.kernelPackages = pkgs.linuxPackages_latest;

    environment.systemPackages = [
        pkgs.unstable.ferdium
    ];

    services.tlp.enable = true;

    services.upower.enable = true;
}
