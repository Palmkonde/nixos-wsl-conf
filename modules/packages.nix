{pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
     vim
     gh
     lazygit
     uv
     stow
     wget
     nodejs
     yt-dlp
     ffmpeg
  ];
}
