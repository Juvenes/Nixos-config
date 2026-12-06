{ config, ... }:
let
  c = config.lib.stylix.colors;
  centre = { halign = "center"; valign = "center"; };
in
{
  stylix.targets.hyprlock.enable = false;

  programs.hyprlock = {
    enable = true;
    settings = {
      general.hide_cursor = true;
      auth.fingerprint.enabled = true;

      background = [{ path = "screenshot"; blur_passes = 3; brightness = 0.5; }];

      label = [
        (centre // { text = "$TIME"; font_size = 110;
          color = "rgb(${c.base0E})"; position = "0, 140"; })
        (centre // { text = ''cmd[update:60000] date "+%A %d %B"''; font_size = 22;
          color = "rgb(${c.base05})"; position = "0, 40"; })
      ];

      input-field = [(centre // {
        size = "300, 52"; position = "0, -60";
        outline_thickness = 2; fade_on_empty = false;
        outer_color = "rgb(${c.base0E})";
        inner_color = "rgb(${c.base01})";
        font_color = "rgb(${c.base05})";
        check_color = "rgb(${c.base0B})";
        fail_color = "rgb(${c.base08})";
        placeholder_text = "mot de passe";
        fail_text = "Raté. Tentative $ATTEMPTS";
      })];
    };
  };
}
