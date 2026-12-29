{ config, pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    autoThemeFiles = {
      dark = "Catppuccin-Mocha";
      light = "Catppuccin-Mocha";
      noPreference = "Catppuccin-Mocha";
      };
    settings = {
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;
      };
  };


}
