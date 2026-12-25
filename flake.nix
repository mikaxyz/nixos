{
  description = "Mika's personal NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tidemail = {
      url = "github:allisonhere/tidemail";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations =
        let
          mkSystem =
            {
              hostConfigurationPath,
              firefoxSlim ? false,
            }:
            nixpkgs.lib.nixosSystem {
              system = "x86_64-linux";
              specialArgs = { inherit inputs; };
              modules = [
                ./configuration.nix
                hostConfigurationPath
                home-manager.nixosModules.home-manager
                {
                  home-manager.useGlobalPkgs = true;
                  home-manager.useUserPackages = true;
                  home-manager.backupFileExtension = "backup";
                  home-manager.users.mika = {
                    imports = [ ./home-manager.nix ];
                    my.firefox.slim = firefoxSlim;
                  };
                }
              ];
            };
        in
        {
          mika-desktop = mkSystem {
            hostConfigurationPath = ./hosts/desktop/configuration.nix;
          };

          mika-laptop = mkSystem {
            hostConfigurationPath = ./hosts/laptop/configuration.nix;
            firefoxSlim = true;
          };
        };

    };
}
