{ pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  time.timeZone = "Europe/Rome";

  i18n.defaultLocale = "it_IT.UTF-8";

  console = {
    font = "JetBrainsMono Nerd Font";
    keyMap = "it";
  };

  users.users.giovaku = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [
      tree
    ];
  };

  environment.systemPackages = with pkgs; [];
}
