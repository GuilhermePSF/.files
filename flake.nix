{
  description = "My NixOS configuration with flakes";

  nixConfig = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    builders-use-substitutes = true;
    always-allow-substitutes = true;
    auto-optimise-store = true;
    max-jobs = 2;
    cores = 4;
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell/3abfa1fc09b62dc4cdeeb7b787886f075696f0b7";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zed-extensions = {
      url = "github:DuskSystems/nix-zed-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:danth/stylix/e31c79f571c5595a155f84b9d77ce53a84745494";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    minegrub-world-sel-theme = {
      url = "github:Lxtharia/minegrub-world-sel-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      stylix,
      rust-overlay,
      minegrub-world-sel-theme,
      ...
    }@inputs:
    {
      nixosConfigurations.nixos-btw =
        let
          my = import ./config.nix;
        in
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit inputs my;
          };
          modules = [
            ./hardware-configuration.nix
            ./configuration.nix

            inputs.minegrub-world-sel-theme.nixosModules.default

            stylix.nixosModules.stylix
            {
              nix.settings = {
                experimental-features = [
                  "nix-command"
                  "flakes"
                ];
                auto-optimise-store = true;
                builders-use-substitutes = true;
                always-allow-substitutes = true;
                max-jobs = 2;
                cores = 4;
                accept-flake-config = true;
              };
              nix.registry.nixpkgs.flake = inputs.nixpkgs;
              nix.channel.enable = false;

              nixpkgs.config.allowUnfree = true;
              nixpkgs.overlays = [
                inputs.nix-vscode-extensions.overlays.default
                inputs.zed-extensions.overlays.default
                rust-overlay.overlays.default

                (final: prev: {
                  unstable = import inputs.nixpkgs-unstable {
                    system = final.stdenv.hostPlatform.system;
                    config.allowUnfree = true;
                  };
                })

                (
                  final: prev:
                  let
                    latestRustPlatform = final.makeRustPlatform {
                      cargo = final.rust-bin.stable.latest.default;
                      rustc = final.rust-bin.stable.latest.default;
                    };
                  in
                  {
                    nix-zed-extensions = prev.nix-zed-extensions.override {
                      rustPlatform = latestRustPlatform;
                    };

                  }
                )
              ];
            }

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = {
                  inherit inputs my;
                };
                users.${my.username} = import ./home.nix;
                backupFileExtension = "backup";
              };
            }
          ];
        };
    };
}
