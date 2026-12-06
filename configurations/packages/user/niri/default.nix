{ pkgs, config, ... }:

{
    imports = [
        ./keybindings.nix
        ./monitors.nix
    ];

    wayland.windowManager.niri = {
        enable = true;
        checkConfig = true;
        xwaylandSatellitePackage = pkgs.xwayland-satellite;

        settings = {
            prefer-no-csd = { };
            screenshot-path = "~/Pictures/screenshots/%Y-%m-%d %H-%M-%S.png";

            input = {
                keyboard.xkb.layout = "be";
                keyboard.numlock = { };
                touchpad = {
                    tap = { };
                    natural-scroll = { };
                };
                mouse.accel-profile = "flat";
                focus-follows-mouse._props.max-scroll-amount = "0%";
            };

            layout = {
                gaps = 16;
                center-focused-column = "never";
                border.width = 2;
                focus-ring.off = { };
                shadow.off = { };
                border.active-color = "#${config.lib.stylix.colors.base0E}";
                border.inactive-color = "#${config.lib.stylix.colors.base02}";
                preset-column-widths._children = [
                    { proportion = 0.33333; }
                    { proportion = 0.5; }
                    { proportion = 0.66667; }
                ];
                default-column-width.proportion = 1.0;
            };

            animations.slowdown = 0.6;
            window-rule._children = [
                { geometry-corner-radius = 2.0; }
                { clip-to-geometry = true; }
            ];

            environment = {
                NIXOS_OZONE_WL = "1";
                DISPLAY = ":0";
            };
        };

        extraConfig = "";
    };
}
