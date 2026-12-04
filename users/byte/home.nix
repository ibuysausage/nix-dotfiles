{...}: {
  imports = [
    ../../home/anki.nix
    ../../home/cava.nix
    ../../home/chromium.nix
    # Needed for Emacs to have nix shell stuff for raylib
    ../../home/direnv.nix
    ../../home/emacs.nix
    ../../home/fastfetch.nix
    ../../home/flameshot.nix
    ../../home/git.nix
    ../../home/homefile.nix
    ../../home/librewolf.nix
    # ../../home/nixvim
    ../../home/omp.nix
    ../../home/single.nix
    ../../home/mpv.nix
    ../../home/sops.nix
    ../../home/stylix.nix
    ../../home/tmux.nix
    ../../home/zsh.nix
  ];

  home = {
    username = "byte";
    homeDirectory = "/home/byte";
    stateVersion = "26.05";
  };

  programs.home-manager.enable = true;
}
