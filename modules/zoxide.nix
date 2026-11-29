{ pkgs, ... }: 
{
  programs.zoxide = {
  	enable = true;
	enableBashIntegration = true;
	flags = [ "--cmd cd" ];
  };

  environment.systemPackages = [ pkgs.fzf ];
}
