{pkgs, ...}: {
  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
  };

  # numworks calculator
  services = {
    udev.packages = [
      pkgs.numworks-udev-rules
    ];

    #clamav = {
    #  daemon.enable = true;
    #  updater.enable = true;
    #};
  };
}
