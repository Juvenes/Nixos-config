{ lib, ... }:

let
       screens = [
        {
            name = "Lenovo Group Limited 0x403D Unknown";
            width = 1920; height = 1200; rate = "60.000";
            x = 0; y = 0;
        }
        {
            name = "Philips Consumer Electronics Company 27E2N1110 UK02544049779";
            width = 1920; height = 1080; rate = "60.000";
            x = 1920; y = 60;
        }
        {
            name = "Iiyama North America PL2497H 1232042204123";
            width = 1920; height = 1080; rate = "60.000";
            x = 3840; y = 60;
        }
    ];

    outputNode = s: {
        output = {
            _args = [ s.name ];
            mode = "${toString s.width}x${toString s.height}@${s.rate}";
            position._props = { x = s.x; y = s.y; };
            scale = s.scale or 1;
        };
    };
in
{
    wayland.windowManager.niri.settings._children = map outputNode screens;
}
