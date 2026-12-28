{pkgs, ...}: {
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    age
    imagemagick
    # SOME FUCKING DEVICE KEEPS
    # TAKING MY SERVERS IP & SERVER GOES DOWN
    # CAN'T FIX IT CUS I DON't OWN MY ROUTER. >:(
    # I fixed it with static ip on that device
    # still good for backup though
    arp-scan
    bat-extras.batman
    brightnessctl
    btop
    cachix
    candy-icons
    curl
    deadnix
    eza
    fd
    ffmpeg
    file
    frogatto
    fzf
    gh
    gimp
    immich-cli
    iw
    jellyfin-desktop
    jellyfin-tui
    just
    keepassxc
    lazygit
    libnotify
    # Some man pages I needed for C/C++ were not found.
    # strtol...
    man-pages
    nix-prefetch
    nix-prefetch-git
    nix-update
    nixfmt
    nodejs
    oh-my-posh
    p7zip
    papirus-icon-theme
    quickshell
    ripgrep
    sameboy
    sops
    ssh-to-age
    st.terminfo
    tree
    tuxedo
    unzip
    vim
    # currently broken
    # BROW HY IS EVERYTHING ALESY BROKEN
    # JUST LET ME HAVE MY MAN PAGES.
    # vvvvvv
    wget
    wine
    xonotic
    yt-dlp
    kdePackages.dolphin
    # fenix rust
    fenix.complete.toolchain
    # Nur pkgs
    nur.repos.ibuysausage.crdl
    nur.repos.ibuysausage.waifufetch
    nur.repos.ibuysausage.nix-reaper
    # Language servers
    # C/C++
    gcc
    gnumake
    clang
    clang-tools
    cppcheck
    gdb
    # Nix
    nixd
    alejandra
    statix
    # Emacs vterm
    cmake
    libtool
    libvterm
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.caskaydia-cove
    nerd-fonts.jetbrains-mono
    nerd-fonts.iosevka
    iosevka
    material-symbols
  ];

  nixpkgs.config.allowUnfree = true;
}
