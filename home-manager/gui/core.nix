{pkgs, ...}: {
  home.packages = with pkgs; [
    bitwarden-desktop
    discord
    yandex-browser
    protonplus
    tor-browser
    qbittorrent
    helium
    ayugram-desktop
    hydralauncher
    burpsuite
  ];

  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
}
