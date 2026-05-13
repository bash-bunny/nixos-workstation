{
  description = "NixOS Forensic/OSINT Investigation Workstation";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfreePredicate = pkg:
            builtins.elem (nixpkgs.lib.getName pkg) [
              "volatility3"
            ];
        };
      };
    in {
      nixosConfigurations.investigator = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          {
            nixpkgs.config.allowUnfreePredicate = pkg:
              builtins.elem (nixpkgs.lib.getName pkg) [
                "volatility3"
              ];
          }
          ./configuration.nix
        ];
      };

      nixosConfigurations.investigator-2 = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          {
            nixpkgs.config.allowUnfreePredicate = pkg:
              builtins.elem (nixpkgs.lib.getName pkg) [
                "volatility3"
              ];
          }
          ./configuration.nix
        ];
      };

      packages.${system}.default = 
        self.nixosConfigurations.investigator.config.system.build.vm;
    };
}
