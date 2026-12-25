{
  description = "NixOS & Home Manager Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nur-packages = {
      url = "github:laerciorodrsf/nur-packages";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nur-packages,
    nix-flatpak,
    ...
  } @ inputs: {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [
          {
            nixpkgs.config.allowUnfree = true;
            nixpkgs.overlays = [nur-packages.overlays.default];
          }
          nix-flatpak.nixosModules.nix-flatpak
          ./configuration.nix
        ];
      };
    };

    homeConfigurations = {
      "laercio@nixos" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
          config.allowUnfree = true;
          overlays = [nur-packages.overlays.default];
        };
        extraSpecialArgs = {inherit inputs;};
        modules = [
          nix-flatpak.homeManagerModules.nix-flatpak
          ./home-manager/home.nix
        ];
      };
    };
  };
}
