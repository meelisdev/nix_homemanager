{ config, pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    autoThemeFiles = {
      dark = "Catppuccin-Frappe";
      light = "Catppuccin-Frappe";
      noPreference = "Catppuccin-Frappe";
      };
    settings = {
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;
      };
  };


}
