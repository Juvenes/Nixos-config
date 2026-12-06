{ pkgs,... }:
{
    home.packages = with pkgs; [
        unstable.vesktop
        impala
        obsidian
        unstable.orca-slicer
    ];

}
