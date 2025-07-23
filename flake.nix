{
  description = "An example NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-24.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-hardware, home-manager }:
    let
      system = "x86_64-linux";
    in {
      nixosModules = {
        # inherit nixos-hardware;
        declarativeHome = { ... }: {
          config = {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
          };
        };
        gnome = ./de/gnome;
        users-oxters168 = ./users/oxters168;
        hardware-configuration = ./hardware-configuration.nix;
        configuration = ./configuration.nix;
      };

      nixosConfigurations = {
        oxtower = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = with self.nixosModules; [
            # ({ config, pkgs, ... }: { nixpkgs.overlays = [ overlay-oxpkgs ]; })
            hardware-configuration
            gnome
            configuration
            home-manager.nixosModules.home-manager
            declarativeHome
            users-oxters168
          ];
        };
      };
    };
}