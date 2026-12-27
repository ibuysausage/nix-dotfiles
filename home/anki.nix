{pkgs, ...}: {
  programs.anki = {
    # enable = true;
    # hahahah by the end of fix by remove i my system will just be nothing
    enable = false;
    theme = "dark";
    addons = [
      (pkgs.ankiAddons.recolor.withConfig {
        config = builtins.fromJSON (builtins.readFile ./anki/catppuccin-mocha.json);
      })
    ];
  };
}
