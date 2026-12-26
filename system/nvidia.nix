{config, pkgs, ...}: {
  # Enable hardware graphics acceleration
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };

  # Load nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = ["modesetting" "nvidia"];

  hardware.nvidia = {
    # Modesetting is required for Wayland
    modesetting.enable = true;

    # Power management (RTX 3050 Mobile / Ampere supports fine-grained offloading)
    powerManagement = {
      enable = true;
      finegrained = true;
    };

    # Use the open-source kernel module (recommended for Turing/Ampere and newer)
    open = true;

    # Enable the Nvidia settings menu (`nvidia-settings`)
    nvidiaSettings = true;

    # Use the stable driver package for the current kernel
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # Optimus PRIME Offload (Intel iGPU + NVIDIA dGPU)
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
