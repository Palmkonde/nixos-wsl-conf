{ config, pkgs, ... }:
{
  programs.git = {
    enables = true;
    config = {
       user.name = "Palmkonde";
       user.email = "chitipat.c2548@gmail.com";
       init.defaultBranch = "main";
    };
  };
}
