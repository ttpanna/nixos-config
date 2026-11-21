{ ... }:

{
  networking.networkmanager.enable = true;

  hardware.bluetooth.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.printing.enable = true;
  services.libinput.enable = true;

  programs.dconf.enable = true;
  programs.xfconf.enable = true;

  services.gvfs.enable = true;
  services.tumbler.enable = true;
  services.upower.enable = true;

  programs.firefox.enable = true;
  programs.fish.enable = true;

  services.openssh.enable = true;
}
