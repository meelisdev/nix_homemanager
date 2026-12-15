{ config, pkgs, ... }:

{

  home.username = "meelis";
  home.homeDirectory = "/home/meelis";

  home.stateVersion = "26.11";

  
  home.sessionVariables = {
     EDITOR = "nvim";
  };

  imports= [
    inputs.nixvim.homeModules.nixvim
    ];

    programs.nixvim = {
      enable = true;

  imports = [
    ./alacritty.nix
    ./i3.nix
    ./polybar.nix
    ./nixvim.nix
  ];

   programs.git = {
    enable = true;
    settings.user = {
      name = "meelisdev";
      email = "meeliskriiva@gmail.com";
    };
  };

  home.packages = [ pkgs.fastfetch ];

  programs.bash = {
  	enable = true;
	initExtra = ''
	fastfetch
	'';
      };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
