{ pkgs, ... }:
{
  stylix = {
    enable = true;
    polarity = "dark";
    opacity.terminal = 0.92;
    base16Scheme = {
      scheme = "Nuit violette";
      base00 = "07060d"; # fond
      base01 = "110f1c"; # fond un peu plus clair
      base02 = "1d1a30"; # sélection
      base03 = "57527a"; # commentaires
      base04 = "9690b8"; # texte discret
      base05 = "e4e0f5"; # texte
      base06 = "f0edfa"; # texte clair
      base07 = "fbfaff"; # blanc
      base08 = "ff4f8b"; # rouge-rose
      base09 = "ff9a5c"; # orange
      base0A = "ffd866"; # jaune
      base0B = "5cf2a6"; # vert
      base0C = "5ce1ff"; # cyan
      base0D = "7a8cff"; # bleu
      base0E = "c77dff"; # violet
      base0F = "ff6ad5"; # rose
    };

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };
  };
}
