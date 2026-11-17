
{ config, lib, pkgs, ... }:

let
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/master.tar.gz";
in
{
  imports = [
  ./hardware-configuration.nix
  ./modules/system/networking.nix
  ./modules/system/bluetooth.nix
  ./modules/system/audio.nix
  ./modules/system/hyprland.nix
  ./modules/system/sddm.nix
  ./modules/system/desktop.nix
  (import "${home-manager}/nixos")
  ]; 
  # Swap
  swapDevices = [
    { device = "/swapfile"; }
  ];

  # Nix
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Home Manager
  home-manager.users.giovaku = import ./home.nix;
  home-manager.backupFileExtension = "backup";
  home-manager.overwriteBackup = true;

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Fuso orario
  time.timeZone = "Europe/Rome";

  # Lingua e tastiera
  i18n.defaultLocale = "it_IT.UTF-8";

  console = {
    font = "JetBrainsMono Nerd Font";
    keyMap = "it";
  };

  # Utente
  users.users.giovaku = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [
      tree
    ];
  };

  # Pacchetti di sistema
  environment.systemPackages = with pkgs; [
    neovim
  ];

  # Versione del sistema: NON modificare
  system.stateVersion = "26.05";
}


