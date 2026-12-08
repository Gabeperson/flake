{
  description = "Flake setup";

  inputs = {
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      # url = "github:nix-community/home-manager";
      # url = "github:nix-community/home-manager/release-26.05";
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # plasma-manager = {
    #   url = "github:nix-community/plasma-manager";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.home-manager.follows = "home-manager";
    # };
    # awww.url = "git+https://codeberg.org/LGFae/awww";
    # noctalia = {
    #   url = "github:noctalia-dev/noctalia";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      niri,
      home-manager,
      ...
    }:
    let
      # system = "x86_64-linux";
      inherit (nixpkgs) lib;
      mkHost =
        {
          host,
          user ? "gabeperson",
        }:
        lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              self
              host
              user
              lib
              ;
          };
          modules = [
            inputs.home-manager.nixosModules.home-manager
            niri.nixosModules.niri
            ./hosts/common.nix
            ./hosts/${host}/configuration.nix
          ];
        };
    in
    {
      nixosConfigurations = {
        gh-lenovo = mkHost {
          host = "gh-lenovo";
        };
        gh-gram = mkHost {
          host = "gh-gram";
        };
        gh-desktop = mkHost {
          host = "gh-desktop";
        };
        sirius = mkHost {
          host = "sirius";
        };
      };
    };
}
