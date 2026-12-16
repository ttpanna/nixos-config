{
  description = "NixOS configuration for ideapad";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager/a19a2a029fa180911bd89c554dca1616e10f4c1d";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darkshadowshell = {
      url = "github:shadowww-dev/DarkShadowShell";
    };

    nixvim.url = "github:nix-community/nixvim";

    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.url = "github:NixOS/nixpkgs/f9a75f41be3a74eab55d3a7679d34ad6cc0da977";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      hermes-agent,
      home-manager,
      plasma-manager,
      silentSDDM,
      darkshadowshell,
      nixvim,
      ...
    }:
    {
      nixosConfigurations.ideapad = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          home-manager.nixosModules.home-manager

          ({ ... }: {

            home-manager.extraSpecialArgs = {
              inherit inputs;
            };

            home-manager.sharedModules = [
              plasma-manager.homeModules.plasma-manager
              nixvim.homeModules.nixvim
            ];
          })

          silentSDDM.nixosModules.default
          darkshadowshell.nixosModules.default
          ./configuration.nix
        ];
      };
    };
}
