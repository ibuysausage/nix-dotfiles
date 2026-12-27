{
  description = "My NixOS flake";

  nixConfig = {
    extra-substituters = [
      "https://grub2-themes.cachix.org"
      "https://ibuysausage-neovim-nightly.cachix.org"
      "https://nix-community.cachix.org"
      "https://ibuysausage-nur.cachix.org"
      "https://fenix.cachix.org"
    ];

    extra-trusted-public-keys = [
      "grub2-themes.cachix.org-1:lmVtdlFNnVzVqgikQDgstzV0tdzA64pDxwEbyykfW14="
      "ibuysausage-neovim-nightly.cachix.org-1:CcVje9KrKo6+tyVied3wfzmAmpyNPysard1GGaNoIoY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "ibuysausage-nur.cachix.org-1:tqoAgFo/8AL/GhbOg9Cp9Fc46hHBnOCOw5V46knhH9I="
      "fenix.cachix.org-1:ecJhr+RdYEdcVgUkjruiYhjbBloIEGov7bos90cZi0Q="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    grub2-themes = {
      url = "github:vinceliuice/grub2-themes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    neovim-nightly-overlay = {
      url = "github:ibuysausage/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    cros-keyboard-map.url = "github:ibuysausage/cros-keyboard-map";
    self.submodules = true;
  };

  outputs = {
    cros-keyboard-map,
    disko,
    fenix,
    grub2-themes,
    home-manager,
    nixpkgs,
    nixpkgs-stable,
    nixvim,
    nur,
    sops-nix,
    stylix,
    ...
  } @ inputs: {
    nixosConfigurations = {
      wildfire = let
        username = "byte";
        system = "x86_64-linux";
        pkgsStable = import nixpkgs-stable {
          inherit system;
          config.allowUnfree = true;
        };
        specialArgs = {inherit username inputs;};
      in
        nixpkgs.lib.nixosSystem {
          inherit specialArgs system;
          modules = [
            ./hosts/wildfire/default.nix
            home-manager.nixosModules.home-manager
            disko.nixosModules.disko
            grub2-themes.nixosModules.default
            nixvim.nixosModules.nixvim
            nur.modules.nixos.default
            sops-nix.nixosModules.sops
            stylix.nixosModules.stylix
            {
              nixpkgs.overlays = [
                fenix.overlays.default
                (final: prev: {
                  iosevka = pkgsStable.iosevka;
                  nerd-fonts =
                    prev.nerd-fonts
                    // {
                      iosevka = pkgsStable.nerd-fonts.iosevka;
                    };
                })
              ];
            }
            {
              home-manager = {
                useUserPackages = true;
                extraSpecialArgs = {inherit inputs;};
                sharedModules = [
                  nixvim.homeModules.nixvim
                  nur.modules.homeManager.default
                  sops-nix.homeManagerModules.sops
                ];
                users.${username} = import ./users/${username}/home.nix;
              };
            }
          ];
        };

      server01 = let
        username = "zinc";
        specialArgs = {inherit username inputs;};
      in
        nixpkgs.lib.nixosSystem {
          inherit specialArgs;
          system = "x86_64-linux";
          modules = [
            home-manager.nixosModules.home-manager
            cros-keyboard-map.nixosModules.default
            nixvim.nixosModules.nixvim
            disko.nixosModules.disko
            grub2-themes.nixosModules.default
            nur.modules.nixos.default
            sops-nix.nixosModules.sops
            stylix.nixosModules.stylix
            ./hosts/server01/default.nix
            {
              home-manager = {
                useUserPackages = true;
                extraSpecialArgs = {inherit inputs;};
                sharedModules = [
                  nur.modules.homeManager.default
                  sops-nix.homeManagerModules.sops
                  nixvim.homeModules.nixvim
                ];
                users.${username} = import ./users/${username}/home.nix;
              };
            }
          ];
        };
    };
  };
}
