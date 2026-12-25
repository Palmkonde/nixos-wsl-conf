{ config, pkgs, ... }:
{
  environment.shellAliases = {
    lz = "lazygit";
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
  };
}
