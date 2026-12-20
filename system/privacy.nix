{lib, ...}: {
  networking.nameservers = [
    "1.1.1.1#one.one.one.one"
    "1.0.0.1#one.one.one.one"
    "2606:4700:4700::1111#one.one.one.one"
    "2606:4700:4700::1001#one.one.one.one"
  ];

  # Prevent NetworkManager from pushing ISP DHCP DNS servers to systemd-resolved
  networking.networkmanager.dns = lib.mkForce "none";

  services.resolved = {
    enable = true;
    dnsovertls = "true";
    dnssec = "allow-downgrade";
    fallbackDns = [
      "1.1.1.1#one.one.one.one"
      "1.0.0.1#one.one.one.one"
      "2606:4700:4700::1111#one.one.one.one"
      "2606:4700:4700::1001#one.one.one.one"
    ];
  };

  programs.amnezia-vpn.enable = true;
}
