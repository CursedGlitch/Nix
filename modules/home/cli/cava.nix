{ config, pkgs, ... }:

{
  programs.cava = {
    enable = true;
    settings = {
      general = {
        bars = 10;
        framerate = 60;
        sens = 100;
      };
      input = {
        method = "pulse";
        source = "auto";
      };
      output = {
        method = "raw";
        raw_target = "/dev/stdout";
        data_format = "ascii";
        ascii_max_range = 7;
      };
      smoothing = {
        monstercat = 1;
        integral = 77;
        decay_speed = 1.6;
      };
    };
  };
}
