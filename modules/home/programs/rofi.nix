
{ config, pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;

    settings.location = "center";
    settings.font = "JetBrainsMono Nerd Font 11";
    settings.modes = [ "drun" ];
    settings.terminal = "kitty";

    settings = {
      show-icons = true;
    };

    theme =
      let
        inherit (config.lib.formats.rasi) mkLiteral;
      in
      {
        "*" = {
          bg = mkLiteral "#1e1e2e";
          bg-alt = mkLiteral "#181825";
          fg = mkLiteral "#cdd6f4";
          selected = mkLiteral "#313244";
          mauve = mkLiteral "#cba6f7";

          background-color = mkLiteral "@bg";
          text-color = mkLiteral "@fg";
        };

        window = {
          width = mkLiteral "40%";
          border = mkLiteral "2px";
          border-color = mkLiteral "@mauve";
          border-radius = mkLiteral "12px";
          padding = mkLiteral "20px";
        };

        mainbox = {
          children = map mkLiteral [ "inputbar" "listview" ];
          spacing = mkLiteral "12px";
        };

        inputbar = {
          background-color = mkLiteral "@bg-alt";
          border-radius = mkLiteral "8px";
          padding = mkLiteral "10px";
          children = map mkLiteral [ "prompt" "entry" ];
        };

        prompt = {
          text-color = mkLiteral "@mauve";
          padding = mkLiteral "0px 8px 0px 0px";
        };

        entry = {
          text-color = mkLiteral "@fg";
        };

        listview = {
          columns = 1;
          lines = 8;
          fixed-height = true;
          background-color = mkLiteral "transparent";
          spacing = mkLiteral "6px";
        };

        element = {
	  spacing = mkLiteral "0px";
          padding = mkLiteral "8px";
          border-radius = mkLiteral "8px";
          background-color = mkLiteral "transparent";
        };

        "element selected" = {
          background-color = mkLiteral "@selected";
          text-color = mkLiteral "@mauve";
        };

        "element-icon" = {
          size = mkLiteral "24px";
        };

        "element-text" = {
          vertical-align = mkLiteral "0.5";
        };
      };
  };
}

