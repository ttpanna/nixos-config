{ ... }:

{
  networking.networkmanager = {
    enable = true;
    insertNameservers = [ "192.168.0.116" ];
  };
  networking.nameservers = [ "192.168.0.116" "1.1.1.1" ];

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
  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      AddKeysToAgent yes
    '';
  };

  # Tailscale (VPN mesh per accedere al Meizu e ad AdGuard anche fuori casa)
  services.tailscale.enable = true;

  # Syncthing (sincronizzazione continua file tra NixOS, Meizu e CMF Phone 2 Pro)
  services.syncthing = {
    enable = true;
    user = "giovaku";
    group = "users";
    dataDir = "/home/giovaku/.local/share/syncthing";
    configDir = "/home/giovaku/.config/syncthing";
    openDefaultPorts = true;
  };
}

