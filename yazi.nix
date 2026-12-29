{ config, pkgs, ... }:

{

  programs.yazi = {
    enable = true;
    theme = {
      filetype = {
        rules = [
	  { fg = "#7AD9E5"; mime = "image/*"; }
	  { fg = "#F3D398"; mime = "video/*"; }
	  { fg = "#F3D398"; mime = "audio/*"; }
	  { fg = "#CD9EFC"; mime = "application/bzip"; }
	];
    };
  };
  
        plugins = with pkgs.yaziPlugins; {
      yatline-catppuccin.package = yatline-catppuccin;
      yatline = {
        package = yatline;
        setup = true;
        settings.theme = lib.mkLuaInline ''require("yatline-catppuccin"):setup("mocha")'';
      };
    };

  };
}
