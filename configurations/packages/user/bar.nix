{ pkgs, config, ... }:
let
  c = config.lib.stylix.colors.withHashtag;

  icon = code: builtins.fromJSON ''"\u${code}"'';
  i = {
    server = icon "f233";
    wifi = icon "f1eb";
    plug = icon "f1e6";
    bt = icon "f293";
    volLow = icon "f027";
    volHigh = icon "f028";
    volOff = icon "f026";
    mic = icon "f130";
    micOff = icon "f131";
    sun = icon "f185";
    bolt = icon "f0e7";
    bat = map icon [ "f244" "f243" "f242" "f241" "f240" ];
    coffee = icon "f0f4";
    moon = icon "f186";
    power = icon "f011";
  };

  systemctl = "${pkgs.systemd}/bin/systemctl";
  niri = "${pkgs.niri}/bin/niri";
  wpctl = "${pkgs.wireplumber}/bin/wpctl";
  brightnessctl = "${pkgs.brightnessctl}/bin/brightnessctl";
  bluetoothctl = "${pkgs.bluez}/bin/bluetoothctl";

  overviewBar = pkgs.writeShellScript "overview-bar" ''
    signal() {
      ${systemctl} --user kill --kill-whom=main -s "$1" waybar.service
    }
    ${niri} msg --json event-stream | while read -r line; do
      case "$line" in
        *'"OverviewOpenedOrClosed":{"is_open":true'*) signal USR1 ;;
        *'"OverviewOpenedOrClosed":{"is_open":false'*) signal USR2 ;;
      esac
    done
  '';

  tailscaleStatus = pkgs.writeShellScript "bar-tailscale" ''
    out=$(${pkgs.tailscale}/bin/tailscale status --json 2>/dev/null | ${pkgs.jq}/bin/jq -c '
      [(.Peer // {})[] | select(.Online)] as $on
      | if .BackendState == "Running"
        then { text: ($on | length | tostring),
               tooltip: (if ($on | length) == 0 then "Aucune machine en ligne"
                         else ($on | map(.HostName) | sort | join("\n")) end),
               class: "up" }
        else { text: "", tooltip: "Tailscale est arrêté", class: "down" }
        end
    ' 2>/dev/null)
    if [ -n "$out" ]; then
      echo "$out"
    else
      echo '{"text":"","tooltip":"Tailscale ne répond pas","class":"down"}'
    fi
  '';

  bluetoothToggle = pkgs.writeShellScript "bar-bluetooth-toggle" ''
    if ${bluetoothctl} show | grep -q "Powered: yes"; then
      ${bluetoothctl} power off
    else
      ${bluetoothctl} power on
    fi
  '';

  powerMenu = pkgs.writeShellScript "bar-power-menu" ''
    choice=$(printf '%s\n' "Verrouiller" "Veille" "Redémarrer" "Éteindre" "Quitter niri" \
      | ${pkgs.fuzzel}/bin/fuzzel --dmenu --lines 5)
    case "$choice" in
      "Verrouiller") ${pkgs.hyprlock}/bin/hyprlock ;;
      "Veille") ${systemctl} suspend ;;
      "Redémarrer") ${systemctl} reboot ;;
      "Éteindre") ${systemctl} poweroff ;;
      "Quitter niri") ${niri} msg action quit --skip-confirmation ;;
    esac
  '';
in
{
  stylix.targets.waybar.enable = false;

  fonts.fontconfig.enable = true;
  home.packages = [ pkgs.nerd-fonts.symbols-only ];

  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.mainBar = {
      layer = "top";
      position = "top";
      start_hidden = true;
      exclusive = false;
      on-sigusr1 = "show";
      on-sigusr2 = "hide";
      margin-top = 14;
      margin-left = 18;
      margin-right = 18;

      modules-left = [ "custom/tailscale" "network" "bluetooth" ];
      modules-center = [ "clock" "clock#date" ];
      modules-right = [
        "wireplumber"
        "wireplumber#mic"
        "backlight"
        "battery"
        "idle_inhibitor"
        "custom/power"
      ];

      "custom/tailscale" = {
        exec = "${tailscaleStatus}";
        return-type = "json";
        interval = 30;
        format = "${i.server} {}";
        on-click = "kitty -e sh -c 'tailscale status; read -r _'";
      };

      network = {
        format-wifi = "${i.wifi}";
        format-ethernet = "${i.plug}";
        format-disconnected = "${i.wifi}";
        tooltip-format-wifi = "{essid}   {signalStrength}%   {ipaddr}";
        tooltip-format-ethernet = "{ifname}   {ipaddr}";
        on-click = "kitty -e impala";
      };

      bluetooth = {
        format = "${i.bt}";
        format-connected = "${i.bt}";
        format-connected-battery = "${i.bt}  {device_battery_percentage}";
        tooltip-format = "Bluetooth {status}";
        tooltip-format-connected = "{device_enumerate}";
        tooltip-format-enumerate-connected = "{device_alias}";
        on-click = "${bluetoothToggle}";
        on-click-right = "blueman-manager";
      };

      clock = {
        format = "{:%H:%M}";
        tooltip-format = "<tt>{calendar}</tt>";
        calendar.format.today = "<span color='${c.base0E}'><b>{}</b></span>";
      };

      "clock#date" = {
        format = "{:%a %d %b}";
        tooltip = false;
      };

      wireplumber = {
        format = "{icon}  {volume}";
        format-muted = "${i.volOff}";
        format-icons = [ i.volLow i.volHigh ];
        scroll-step = 5;
        max-volume = 100;
        tooltip-format = "{node_name}";
        on-click = "${wpctl} set-mute @DEFAULT_AUDIO_SINK@ toggle";
        on-click-right = "pavucontrol";
      };

      "wireplumber#mic" = {
        node-type = "Audio/Source";
        format = "${i.mic}";
        format-muted = "${i.micOff}";
        tooltip-format = "{node_name}   {volume}%";
        on-click = "${wpctl} set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
      };

      backlight = {
        format = "${i.sun}  {percent}";
        tooltip = false;
        on-scroll-up = "${brightnessctl} -q set 5%+";
        on-scroll-down = "${brightnessctl} -q set 5%-";
      };

      battery = {
        states = {
          warning = 25;
          critical = 10;
        };
        format = "{icon}  {capacity}";
        format-charging = "${i.bolt}  {capacity}";
        format-icons = i.bat;
        tooltip-format = "{timeTo}";
      };

      idle_inhibitor = {
        format = "{icon}";
        format-icons = {
          activated = i.coffee;
          deactivated = i.moon;
        };
        tooltip-format-activated = "Veille bloquée";
        tooltip-format-deactivated = "Veille automatique";
      };

      "custom/power" = {
        format = i.power;
        tooltip = false;
        on-click = "${powerMenu}";
      };
    };

    style = ''
      * {
        font-family: sans-serif, "Symbols Nerd Font";
        font-size: 14px;
        min-height: 0;
        border: none;
      }

      window#waybar {
        background: transparent;
      }

      .modules-left,
      .modules-center,
      .modules-right {
        background: alpha(${c.base00}, 0.94);
        border: 1px solid ${c.base02};
        border-radius: 999px;
        padding: 4px 6px;
      }

      .modules-center {
        border-color: ${c.base0E};
      }

      .module {
        color: ${c.base05};
        padding: 4px 12px;
        border-radius: 999px;
      }

      .module:hover {
        background: ${c.base02};
      }

      #clock {
        color: ${c.base0E};
        font-size: 15px;
        font-weight: bold;
      }

      #clock.date {
        color: ${c.base04};
        font-weight: normal;
        padding-left: 0;
      }

      #custom-tailscale.up { color: ${c.base0B}; }
      #custom-tailscale.down,
      #network.disconnected,
      #bluetooth.off,
      #bluetooth.disabled,
      #idle_inhibitor.deactivated,
      #wireplumber.mic { color: ${c.base03}; }

      #bluetooth.connected { color: ${c.base0C}; }
      #idle_inhibitor.activated { color: ${c.base0A}; }

      #wireplumber.muted,
      #wireplumber.mic.muted,
      #battery.critical:not(.charging),
      #custom-power { color: ${c.base08}; }

      #battery.warning:not(.charging) { color: ${c.base0A}; }
      #battery.charging { color: ${c.base0B}; }

      tooltip {
        background: ${c.base01};
        border: 1px solid ${c.base02};
        border-radius: 10px;
      }

      tooltip label {
        color: ${c.base05};
      }
    '';
  };

  systemd.user.services.overview-bar = {
    Unit = {
      Description = "Montre la barre dans la vue d'ensemble de niri";
      After = [ "graphical-session.target" "waybar.service" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${overviewBar}";
      Restart = "always";
      RestartSec = 2;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
