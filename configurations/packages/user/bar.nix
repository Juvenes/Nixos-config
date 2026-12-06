{ pkgs, ... }:
let
  overviewBar = pkgs.writeShellScript "overview-bar" ''
    shown=false
    ${pkgs.niri}/bin/niri msg --json event-stream | while read -r line; do
      case "$line" in
        *OverviewOpenedOrClosed*)
          case "$line" in
            *'"is_open":true'*) want=true ;;
            *) want=false ;;
          esac
          if [ "$want" != "$shown" ]; then
            ${pkgs.procps}/bin/pkill -SIGUSR1 waybar
            shown=$want
          fi
          ;;
      esac
    done
  '';
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.mainBar = {
      layer = "top";
      position = "top";
      start_hidden = true;
      exclusive = false;
      modules-center = [ "clock" "bluetooth" "pulseaudio" "backlight" "battery" ];
      clock.format = "{:%H:%M   %a %d %b}";
      bluetooth = {
        format = "bt {status}";
        format-connected = "bt {device_alias}";
        on-click = "blueman-manager";
      };
      pulseaudio = {
        format = "son {volume}%";
        format-muted = "son coupé";
        on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };
      backlight.format = "écran {percent}%";
      battery.format = "bat {capacity}%";
    };
  };

  systemd.user.services.overview-bar = {
    Unit = {
      Description = "Montre la barre dans la vue d'ensemble";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${overviewBar}";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
