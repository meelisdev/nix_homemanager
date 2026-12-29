{ config, pkgs, lib, ... }:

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
        settings = {
	  theme = lib.mkLuaInline ''require("yatline-catppuccin"):setup("mocha")'';

	 header_line = {
        left = {
          section_a = [ { type = "line"; name = "tabs"; } ];
          section_b = [ ];
          section_c = [ ];
        };
        right = {
          section_a = [ { type = "string"; name = "date"; params = [ "%H:%M" ]; } ];
          section_b = [ ];
          section_c = [ ];
        };
      };

      settings.status_line = {
        left = {
          section_a = [ { type = "string"; name = "tab_mode"; } ];
          section_b = [ { type = "string"; name = "hovered_size"; } ];
          section_c = [ { type = "string"; name = "hovered_name"; } ];
        };
        right = {
          section_a = [ { type = "string"; name = "cursor_position"; } ];
          section_b = [ { type = "string"; name = "cursor_percentage"; } ];
          section_c = [ { type = "coloreds"; name = "permissions"; } ];
        };
      };
      };
      };
    };

  };
}
