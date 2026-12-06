{ ... }:
{
    programs.fuzzel = {
        enable = true;
        settings = {
            main = {
                dpiaware = "no";
                width = 40;
                lines = 10;
                horizontal-pad = 24;
                vertical-pad = 20;
                inner-pad = 12;
                line-height = 26;
            };
            border = {
            width = 2;
            radius = 12;
            };
        };
    };
    services.cliphist.enable = true;
}
