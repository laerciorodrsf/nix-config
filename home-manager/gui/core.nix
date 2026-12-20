{ pkgs, ... }:
{
  home.packages = with pkgs; [
    bitwarden-desktop
    brave-origin
    discord
    yandex-browser
  ];
}