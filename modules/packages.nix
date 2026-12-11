{pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
     vim
     gh
     lazygit
     uv
     stow
     wget
     claude-code
     nodejs
     yt-dlp
     ffmpeg
  ];
}
