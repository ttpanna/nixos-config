{ ... }:

{
  programs.eww.enable = true;

  xdg.configFile = {
    "eww/eww.yuck".source = ../configs/eww/eww.yuck;
    "eww/eww.scss".source = ../configs/eww/eww.scss;
    "eww/scripts/toggle-panel.sh".source =
      ../configs/eww/scripts/toggle-panel.sh;
  };
}
