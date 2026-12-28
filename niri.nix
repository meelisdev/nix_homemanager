{ config, pkgs, ... }:

{

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    };

  wayland.windowManager.niri.enable = true;

}
