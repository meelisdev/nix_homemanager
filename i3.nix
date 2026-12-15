{ config, pkgs, lib, ... }:
{

  xsession.windowManager.i3 = {
    enable = true;
    config = {
      modifier = "Mod4";   # Super key
      terminal = "alacritty";
      menu = "${pkgs.rofi}/bin/rofi -show drun";

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 10.0;
      };


       keybindings =
         lib.mkOptionDefault {
           # Full screen, saved to ~/Pictures
           "Print" = "exec --no-startup-id maim ~/Pictures/$(date +%F_%H-%M-%S).png";

           # Select area, copy to clipboard
           "Ctrl+Shift+e" = "exec --no-startup-id maim -s | xclip -selection clipboard -t image/png";

           # Active window, saved to file
           "Ctrl+Shift+w" = "exec --no-startup-id maim -i $(xdotool getactivewindow) ~/Pictures/$(date +%F_%H-%M-%S).png";
    
           "Ctrl+Shift+L" = "exec i3lock";
    };

      gaps = {
        inner = 8;
        outer = 4;
      };
      
      bars = [];

      window.border = 2;

      startup = [
        { command = "${pkgs.feh}/bin/feh --bg-fill ~/Downloads/Formula2.jpg"; always = true; notification = false; }
        { command = "${pkgs.networkmanagerapplet}/bin/nm-applet"; notification = false; }
      ];
    };
  };
}
