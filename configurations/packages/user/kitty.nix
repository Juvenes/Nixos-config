{ ... }:

{
    programs.kitty = {
        enable = true;
        shellIntegration.enableFishIntegration = true;

        settings = {
            confirm_os_window_close  = 0;
            cursor_shape             = "block";
            cursor_trail             = 0;
            enable_audio_bell        = false;
            window_padding_width     = 22;
            shell                    = "fish";
            hide_window_decorations  = "yes";
            background_opacity       = "0.92";
        };

    };
}
