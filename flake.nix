
{
  description = "NixOS configuration for ideapad";

    inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  }; 

    outputs = { self, nixpkgs, home-manager, silentSDDM, ... }: {
    nixosConfigurations.ideapad = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        home-manager.nixosModules.home-manager
        silentSDDM.nixosModules.default
        ./configuration.nix
      ];
    };
  };
}

