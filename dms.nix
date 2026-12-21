{ config, pkgs, ... }:
{
  programs.dank-material-shell = {
    enable = true;
    enableSystemd = true;
    package = inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
}
