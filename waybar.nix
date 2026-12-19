{ config, pkgs, ... }:
{

programs.waybar = {
  enable = true;
  settings.mainBar = {
    layer = "top";
    position = "top";
    modules-left = [ "dwl/workspaces" ];
    modules-center = [ "clock" ];
    modules-right = [ "pulseaudio" "network" "battery" ];
    };
    style = ''
    * { font-family: monospace; font-size: 13px; }
    '';
    };
    }
