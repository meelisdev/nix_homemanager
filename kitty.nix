{ config, pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    autoThemeFiles = {
      dark = "tokyo_night_night";
      light = "Github_Light";
      noPreference = "tokyo_night_night";
      };
  };


}
