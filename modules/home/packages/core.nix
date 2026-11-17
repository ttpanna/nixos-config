
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    git
    fastfetch
    kitty
    hyprlauncher
    hyprpaper
    nerd-fonts.jetbrains-mono
    pavucontrol
    grim
    (thunar.override {
      thunarPlugins = [
        thunar-archive-plugin
        thunar-volman
      ];
    })
    file-roller
    opencode
    vscodium
  ];
}

