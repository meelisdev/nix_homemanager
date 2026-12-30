{ config, pkgs, ... }:

{

  programs.keepasscx.enable = true;

  home.packages = [ pkgs.fastfetch ];

}
