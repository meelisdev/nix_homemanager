{ config, pkgs, ... }:
{
  programs.dank-material-shell = {
    enable = true;
    enableSystemd = true;
  };
}
