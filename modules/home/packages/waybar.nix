
{ ... }:

{
  programs.waybar.enable = true;

  xdg.configFile."waybar/config.jsonc".text = ''
    {
      "layer": "top",
      "position": "top",
      "height": 42,
      "spacing": 8,

      "modules-left": [
        "hyprland/workspaces"
      ],

      "modules-center": [
        "clock"
      ],

      "modules-right": [
        "pulseaudio",
        "network",
        "bluetooth",
        "battery",
        "tray"
      ],

      "hyprland/workspaces": {
        "format": "{icon}",
        "format-icons": {
          "active": "󰮯",
          "default": "󰊠"
        },
        "persistent-workspaces": {
          "*": 5
        },
        "on-click": "activate"
      },

      "clock": {
        "format": "󰥔  {:%H:%M  |  %d/%m/%Y}",
        "tooltip": false
      },

      "pulseaudio": {
        "format": "󰕾  {volume}%",
        "format-muted": "󰖁  Muted",
        "scroll-step": 5,
        "on-click": "bash /home/giovaku/.config/eww/scripts/toggle-panel.sh audio",
        "on-click-right": "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      },

      "network": {
        "format-wifi": "󰤨  {signalStrength}%",
        "format-ethernet": "󰈀  Ethernet",
        "format-disconnected": "󰤭  Offline",
        "tooltip": true,
        "on-click": "bash /home/giovaku/.config/eww/scripts/toggle-panel.sh wifi"
      },

      "bluetooth": {
        "format": "󰂯",
        "format-on": "󰂯",
        "format-off": "󰂲",
        "format-disabled": "󰂲",
        "format-connected": "󰂯 {num_connections}",
        "tooltip": true,
        "on-click": "bash /home/giovaku/.config/eww/scripts/toggle-panel.sh bluetooth"
      },

      "battery": {
        "format": "{icon}  {capacity}%",
        "format-icons": [
          "󰂎",
          "󰁺",
          "󰁻",
          "󰁼",
          "󰁽",
          "󰁾",
          "󰁿",
          "󰂀",
          "󰂁",
          "󰂂",
          "󰁹"
        ],
        "states": {
          "warning": 30,
          "critical": 15
        },
        "on-click": "bash /home/giovaku/.config/eww/scripts/toggle-panel.sh battery"
      },

      "tray": {
        "icon-size": 16,
        "spacing": 10
      }
    }
  '';

  xdg.configFile."waybar/style.css".text = ''
    * {
      font-family: "JetBrainsMono Nerd Font";
      font-size: 13px;
      border: none;
      min-height: 0;
    }

    window#waybar {
      background: transparent;
      color: #cdd6f4;
    }

    .modules-left,
    .modules-center,
    .modules-right {
      background: rgba(17, 17, 27, 0.88);
      border: 1px solid rgba(137, 180, 250, 0.16);
      border-radius: 18px;
      padding: 4px 10px;
    }

    #workspaces button {
      color: #6c7086;
      background: transparent;
      border-radius: 12px;
      padding: 0 8px;
      margin: 2px;
      transition: all 0.2s ease;
    }

    #workspaces button.active {
      color: #cba6f7;
      background: rgba(203, 166, 247, 0.18);
    }

    #workspaces button:hover {
      color: #89b4fa;
      background: rgba(137, 180, 250, 0.15);
    }

    #clock {
      color: #cba6f7;
      padding: 0 12px;
      font-weight: bold;
    }

    #pulseaudio,
    #network,
    #bluetooth,
    #battery,
    #tray {
      padding: 0 9px;
      margin: 0 2px;
    }

    #pulseaudio {
      color: #89b4fa;
    }

    #network {
      color: #94e2d5;
    }

    #battery {
      color: #a6e3a1;
    }

    #battery.warning {
      color: #f9e2af;
    }

    #battery.critical {
      color: #f38ba8;
    }

    #tray {
      color: #cdd6f4;
    }

    tooltip {
      background: #1e1e2e;
      color: #cdd6f4;
      border: 1px solid #45475a;
      border-radius: 10px;
    }
  '';
}

