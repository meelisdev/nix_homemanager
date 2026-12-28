{ config, pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    autoThemeFiles = {
      dark = "tokyo_night_night";
      light = "tokyo_night_night";
      noPreference = "tokyo_night_night";
      };
    settings = {
      hide_window_decorations = "yes";
      };
  };


}
