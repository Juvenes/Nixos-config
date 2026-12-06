{ inputs, lib, settings, ... }:

{
    boot.tmp.cleanOnBoot = true;
    boot.consoleLogLevel = 0;
    boot.kernelParams = [ "quiet" "udev.log_level=3" ];
    boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
    };

    networking = {
        wireless.iwd.enable = lib.mkDefault true;
        networkmanager.wifi.backend = "iwd";
        nameservers = [ "1.1.1.1" "9.9.9.9" ]; # Cloudflare DNS
    };

    environment.etc.hosts.mode = "0644";

    time.timeZone = "Europe/Brussels";
    i18n = {
        defaultLocale = "en_US.UTF-8";
        extraLocaleSettings = {
            LC_ADDRESS = "fr_FR.UTF-8";
            LC_IDENTIFICATION = "fr_FR.UTF-8";
            LC_MEASUREMENT = "fr_FR.UTF-8";
            LC_MONETARY = "fr_FR.UTF-8";
            LC_NAME = "fr_FR.UTF-8";
            LC_NUMERIC = "fr_FR.UTF-8";
            LC_PAPER = "fr_FR.UTF-8";
            LC_TELEPHONE = "fr_FR.UTF-8";
            LC_TIME = "fr_FR.UTF-8";
        };
    };

    services.xserver.xkb.layout = "be";
    console.keyMap = "be-latin1";

    nixpkgs.overlays = [(
        final: prev: {
            unstable = import inputs.nixpkgs-unstable {
                system = settings.system;
                config.allowUnfree = true;
            };
        }
    )];

    imports =
        [
            ./packages/user # Default user packages (with home-manager)
            ./packages/system # Default system packages
            settings.desktop
        ];

    users.users.${settings.username} = {
        isNormalUser = true;
        description = settings.username;
        extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" ];
    };
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    system.stateVersion = "25.11"; # Did you read the comment?
}
