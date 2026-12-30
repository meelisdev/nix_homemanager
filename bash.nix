{ config, pkgs, ... }:

{

  programs.bash = {
  	enable = true;
	initExtra = ''
	fastfetch -l NixOS2
	'';
      };
  

}
