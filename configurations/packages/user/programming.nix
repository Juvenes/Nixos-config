{ pkgs, ... }:

{
    home.packages = with pkgs; [
        python313
        python314Packages.requests
        python313Packages.pip
        shellify
        gnumake
    ];

    programs.yarn.enable = true;
}
