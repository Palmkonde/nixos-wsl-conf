{ config, pkgs, ... }:
{
  programs.git = {
    enable = true;
    config = {
       user.name = "Palmkonde";
       user.email = "chitipat.c2548@gmail.com";
       init.defaultBranch = "main";
      
       credential = {
           "https://github.com".helper = "!${pkgs.gh}/bin/gh auth git-credential";
           "https://gist.github.com".helper = "!${pkgs.gh}/bin/gh auth git-credential";
       };
    };

  };
}
