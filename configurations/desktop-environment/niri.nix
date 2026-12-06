{ settings, ... }:

{
    imports = [ ../packages/system/niri.nix ];

    home-manager.users.${settings.username}.imports = [
        ../packages/user/niri
    ];
}
