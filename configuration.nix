
{ lib, ... }:

{
  imports = [
    ./hosts/ideapad
    ./modules/system/imports.nix
  ];

  boot.kernelParams = [ "systemd.gpt_auto=0" ]; 

  services.xserver.xkb.layout = "it";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.giovaku = import ./home.nix;

    backupFileExtension = "backup";
    overwriteBackup = true;
  };

  system.stateVersion = "26.05";
}

