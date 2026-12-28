{ config, pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    autoThemeFiles = {
      dark = "CatppuccinFrappe";
      light = "CatppuccinFrappe";
      };
  };


}
