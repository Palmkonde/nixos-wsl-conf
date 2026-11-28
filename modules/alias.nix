{ config, pkgs, ... }:
{
  environment.shellAliases = {
    lz = "lazygit";
    rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
  };
}
