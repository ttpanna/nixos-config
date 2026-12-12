
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    git
    fastfetch
    kitty
    rofi-wayland
    hyprpaper
    nerd-fonts.jetbrains-mono
    pavucontrol
    grim
    python3
    nodejs
    (thunar.override {
      thunarPlugins = [
        thunar-archive-plugin
        thunar-volman
      ];
    })
    file-roller
    vscodium
    pi-coding-agent
    wl-clipboard
  ];
}

