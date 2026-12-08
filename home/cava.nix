{pkgs, ...}: {
  programs.cava = {
    enable = true;
    settings = {
      general = {
        # 0 = auto: bar count follows the terminal width
        bars = 0;
        bar_width = 2;
        bar_spacing = 1;
        framerate = 60;
      };

      input = {
        method = "pulse";
        source = "auto";
      };

      output = {
        method = "noncurses";
        channels = "stereo";
      };

      color = {
        gradient = 1;
        gradient_count = 8;
        gradient_color_1 = "'#9ECE6A'";
        gradient_color_2 = "'#1ABC9C'";
        gradient_color_3 = "'#7DCFFF'";
        gradient_color_4 = "'#2AC3DE'";
        gradient_color_5 = "'#7AA2F7'";
        gradient_color_6 = "'#7DCFFF'";
        gradient_color_7 = "'#BB9AF7'";
        gradient_color_8 = "'#E0AF68'";
      };

      smoothing = {
        noise_reduction = 85;
        monstercat = 1;
        waves = 0;
        gravity = 120;
      };

      eq = {
        "1" = 0.8;
        "2" = 0.9;
        "3" = 1.0;
        "4" = 1.1;
        "5" = 1.2;
      };
    };
    package = pkgs.writeShellScriptBin "cava" ''
      [ -t 0 ] || exec st -c st-plain -g 150x35+400+200 -e ${pkgs.cava}/bin/cava "$@"
      exec ${pkgs.cava}/bin/cava "$@"
    '';
  };
}
