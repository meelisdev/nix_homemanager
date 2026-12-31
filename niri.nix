{ config, pkgs, lib, ... }:

{

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      theme = {
#        mode = "dark";
	source = lib.mkForce "custom";
	};


    wallpaper = {
      enabled = true;
 #     default.path = "/home/meelis/Downloads/Catppuccin/hollow-knight.jpg";

    };
   };
  };

#  wayland.windowManager.niri.enable = true;

}
