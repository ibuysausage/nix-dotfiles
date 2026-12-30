{pkgs, ...}: {
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    # frogatto
    adwaita-icon-theme
    age
    arp-scan
    bat-extras.batman
    brightnessctl
    btop
    bugdom
    cachix
    candy-icons
    curl
    deadnix
    eza
    fd
    ffmpeg
    file
    fzf
    gh
    gimp
    imagemagick
    immich-cli
    iw
    jellyfin-desktop
    jellyfin-tui
    just
    keepassxc
    lazygit
    libnotify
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
    supertuxkart
    tree
    tuxedo
    unzip
    vim
    vvvvvv
    wget
    wine
    xonotic
    yt-dlp
    kdePackages.dolphin
    # fenix rust
    fenix.complete.toolchain
    # Nur pkgs
    nur.repos.ibuysausage.crdl
    nur.repos.ibuysausage.nix-reaper
    nur.repos.ibuysausage.snix
    nur.repos.ibuysausage.waifufetch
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
