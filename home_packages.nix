{ config, pkgs, ... }:

{

  programs.keepassxc.enable = true;

  home.packages = [ pkgs.fastfetch ];

}
