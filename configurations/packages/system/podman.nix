{ pkgs,... }:

{
    virtualisation.podman = {
        enable = true;
    };

    virtualisation.containerd = {
        enable = true;
    };
    users.users.roole = {
        extraGroups = [ "podman" ];
    };
    environment.systemPackages = with pkgs;[
        podman-compose
    ];
}
