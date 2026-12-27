{pkgs, ...}: {
  programs.anki = {
    # enable = true;
    enable = false;
    theme = "dark";
    addons = [
      (pkgs.ankiAddons.recolor.withConfig {
        config = builtins.fromJSON (builtins.readFile ./anki/catppuccin-mocha.json);
      })
    ];
  };
}
