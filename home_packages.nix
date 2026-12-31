{ config, pkgs, inputs, ... }:

{

  programs.keepassxc.enable = true;

  imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

  services.flatpak.packages = [ "app.zen_browser.zen" ];

  # ...your existing config...

#  programs.firefox.enable = true;

#  programs.chromium.enable = true;

#  programs.brave.enable = true;

  home.packages = [ pkgs.fastfetch ];

}
