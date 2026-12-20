{pkgs, ... }:
{
  home.packages = with pkgs; [
    fastfetch
    yt-dlp
  ];
}