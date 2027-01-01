{ config, pkgs, inputs, ... }:

{

  programs.keepassxc.enable = true;
  
  services.dwm-status.enable = true;

#  programs.firefox.enable = true;

#  programs.chromium.enable = true;

#  programs.brave.enable = true;

  home.packages = [ pkgs.fastfetch ];

}
