
{ lib, ... }:

{
  imports = [
    ./hosts/ideapad
    ./modules/system/imports.nix
  ];

  swapDevices = lib.mkForce [
    {
      device = "/swapfile";
      size = 16 * 1024;
    }
  ];

  boot.kernelParams = [ "systemd.gpt_auto=0" ]; 

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.giovaku = import ./home.nix;

    backupFileExtension = "backup";
    overwriteBackup = true;
  };

  system.stateVersion = "26.05";
}

