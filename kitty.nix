{ config, pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    themeFile = "gruvbox-dark-hard"; 
      
    settings = {
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;
      };
  };


}
