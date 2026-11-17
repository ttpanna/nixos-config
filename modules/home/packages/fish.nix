{ ... }:

{
  programs.fish = {
    enable = true;

    shellInit = ''
      set -gx SHELL /run/current-system/sw/bin/fish
    '';

    interactiveShellInit = ''
      set fish_greeting

      set -l cols (tput cols 2>/dev/null)

      if test -n "$cols"; and test "$cols" -lt 100
        fastfetch --logo none
      else
        fastfetch
      end
    '';

    shellAliases = {
      nrs = "sudo nixos-rebuild switch";
      cdnconf = "cd /etc/nixos";
      cdhconf = "cd ~/.config/hypr";
      cdewconf = "cd ~/.config/eww";
    };
  };
}
