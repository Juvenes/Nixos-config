{ pkgs, ... }:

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
                # Matches the old `follow_mouse = 2`.
                focus-follows-mouse._props.max-scroll-amount = "0%";
            };

            layout = {
                gaps = 8;
                center-focused-column = "never";
                # Colours left unset on purpose: niri's own defaults until Stylix.
                border.width = 2;
                focus-ring.off = { };
                shadow.off = { };
                preset-column-widths._children = [
                    { proportion = 0.33333; }
                    { proportion = 0.5; }
                    { proportion = 0.66667; }
                ];
                default-column-width.proportion = 0.5;
            };

            # Short animations.
            animations.slowdown = 0.6;
            # Slightly rounded corners.
            window-rule._children = [
                { geometry-corner-radius = 6.0; }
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
