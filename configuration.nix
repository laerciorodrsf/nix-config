{
  config,
  pkgs,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./system/privacy.nix
    ./system/nvidia.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Locale & timezone
  time.timeZone = "America/Recife";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop & keyboard
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };
  console.keyMap = "br-abnt2";

  # Printing
  services.printing.enable = true;

  # Flatpak
  services.flatpak.enable = true;

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User
  users.users."laercio" = {
    isNormalUser = true;
    description = "Laércio";
    extraGroups = ["networkmanager" "wheel" "podman"];
  };

  # Nix & nixpkgs
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];

  # System programs & packages
  programs.steam.enable = true;
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
  ];

  # Workaround for Chromium/Electron freezes on Wayland with hybrid graphics (Intel + NVIDIA).
  # Forces Vulkan and EGL to use the integrated Intel GPU by default.
  # Note: when using nvidia-offload, unset these variables first:
  #   env -u VK_DRIVER_FILES -u __EGL_VENDOR_LIBRARY_FILENAMES nvidia-offload <command>
  # Ref: https://bbs.archlinux.org/viewtopic.php?id=302138&p=2
  environment.sessionVariables = {
    VK_DRIVER_FILES = "/run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json";
    __EGL_VENDOR_LIBRARY_FILENAMES = "/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json";
  };

  # Podman
  virtualisation.podman = {
    enable = true;
    defaultNetwork.settings = { dns_enabled = true; };
  };

  # Garbage collector
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  system.stateVersion = "26.11";
}
