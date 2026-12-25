{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    claude-code.url = "github:sadjow/claude-code-nix";
    nvf.url = "github:notashelf/nvf";
  };

  outputs = { self, nixpkgs, nixos-wsl, nvf, ... }@inputs: {
    
    # packages."x86_64-linux".default = (nvf.lib.neovimConfiguration {
    #   pkgs = nixpkgs.legacyPackages."x86_64-linux";
    #   modules = [ modules/nvf.nix ];
    # }).neovim;
    
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix

	nixos-wsl.nixosModules.default
	nvf.nixosModules.default
      ];
    };
  };
}
