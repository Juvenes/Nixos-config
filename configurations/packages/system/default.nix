{ pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;

    environment.systemPackages = with pkgs; [
        wget
        killall
        ntfs3g
        lsof
        usbutils
    ];

    fonts.packages = with pkgs; [
        material-icons
        font-awesome
        nerd-fonts.jetbrains-mono
    ];

    services.fwupd.enable = true;

    imports = [
        ./doas.nix
        ./git.nix
        ./podman.nix
        ./firewall.nix
        ./bluetooth.nix
        ./pipewire
        ./printer.nix
        ./libvirt.nix
        ./tailscale.nix
        ./stylix.nix
        ./greetd.nix
        ./yubikey.nix
    ];
}
