{ config, pkgs, ... }:

{

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      theme = {
        mode = "dark";
	source = "builtin";
	builtin = "Catppuccin";
	};


    wallpaper = {
      enabled = true;
      default.path = "/home/meelis/Downloads/Catppuccin/hollow-knight.jpg";

    };
   };
  };

#  wayland.windowManager.niri.enable = true;

}
