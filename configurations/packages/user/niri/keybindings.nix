{ pkgs, ... }:

let
    sh = cmd: [ "sh" "-c" cmd ];
    media = cmd: { _props.allow-when-locked = true; spawn = sh cmd; };
in
{
    wayland.windowManager.niri.settings.binds = {
        # --- apps -----------------------------------------------------------
        "Mod+Return".spawn = [ "kitty" ];
        "Mod+T".spawn = [ "kitty" ];
        "Mod+A".spawn = [ "firefox" ];
        "Mod+B".spawn = [ "firefox" "--private-window" ];
        "Mod+Shift+B".spawn = [ "firefox" ];
        "Mod+O".spawn = [ "firefox" "-P" "Personnal" ];
        "Mod+U".spawn = [ "vesktop" ];
        "Mod+I".spawn = [ "kitty" "--title" "fastfetch" "-e" "fastfetch" ];
        "Mod+N".spawn = sh "$HOME/personnal/quicknote/bin/quicknote";

        # --- window switching (niri built-ins, no external tool) -------------
        "Mod+Grave".toggle-overview = { };
        "Mod+Tab".focus-window-previous = { };

        # --- monitors: Alt+arrows focus, Alt+Shift+arrows move --------------
        "Alt+Left".focus-monitor-left = { };
        "Alt+Right".focus-monitor-right = { };
        "Alt+Up".focus-monitor-up = { };
        "Alt+Down".focus-monitor-down = { };
        "Alt+Shift+Left".move-window-to-monitor-left = { };
        "Alt+Shift+Right".move-window-to-monitor-right = { };
        "Alt+Shift+Up".move-window-to-monitor-up = { };
        "Alt+Shift+Down".move-window-to-monitor-down = { };

        # --- windows and columns --------------------------------------------
        "Mod+Q".close-window = { };
        "Mod+Left".focus-column-left = { };
        "Mod+Right".focus-column-right = { };
        "Mod+Up".focus-window-up = { };
        "Mod+Down".focus-window-down = { };
        "Mod+Shift+Left".move-column-left = { };
        "Mod+Shift+Right".move-column-right = { };
        "Mod+Shift+Up".move-window-up = { };
        "Mod+Shift+Down".move-window-down = { };
        "Mod+Ctrl+Left".set-column-width = "-10%";
        "Mod+Ctrl+Right".set-column-width = "+10%";
        "Mod+Ctrl+Up".set-window-height = "-10%";
        "Mod+Ctrl+Down".set-window-height = "+10%";
        "Mod+F".maximize-column = { };
        "Mod+Shift+F".fullscreen-window = { };
        "Mod+W".toggle-window-floating = { };
        "Mod+C".center-column = { };
        "Mod+Shift+E".quit = { };

        # --- screenshots (niri built-in) ------------------------------------
        "Mod+S".screenshot = { };
        "Print".screenshot-screen = { };
        "Mod+Shift+S".screenshot-window = { };

        # --- media and brightness --------------------------------------------
        "XF86AudioRaiseVolume" = media "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+";
        "XF86AudioLowerVolume" = media "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "XF86AudioMute"        = media "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioMicMute"     = media "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        "Ctrl+XF86AudioMute"   = media "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        "XF86MonBrightnessUp"   = media "brightnessctl set 5%+";
        "XF86MonBrightnessDown" = media "brightnessctl set 5%-";
        "XF86AudioPlay" = media "playerctl play-pause";
        "XF86AudioPrev" = media "playerctl previous";
        "XF86AudioNext" = media "playerctl next";
    };
}
