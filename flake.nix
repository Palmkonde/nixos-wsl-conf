{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    claude-code.url = "github:sadjow/claude-code-nix";
    nvf.url = "github:notashelf/nvf";
  };

  outputs = { self, nixpkgs, nixos-wsl, nvf, ... }@inputs: {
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
