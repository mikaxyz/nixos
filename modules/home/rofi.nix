{ config, pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    theme = "material";
    settings = {
      modi = "drun,run,window";
      show-icons = true;
      drun-display-format = "{name}";
      icon-theme = "Papirus-Dark";
    };
  };
}
