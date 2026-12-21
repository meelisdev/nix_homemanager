{ config, pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    # Kui käivitad Hyprlandi UWSM-iga, keela Home Manageri systemd-integratsioon (väldib konflikte):
    systemd.enable = false;
  };
}
