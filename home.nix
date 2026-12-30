{ config, pkgs, ... }:

{

  home.username = "meelis";
  home.homeDirectory = "/home/meelis";

  home.stateVersion = "26.11";

  
  imports = [
    ./kitty.nix
    ./niri.nix
    ./yazi.nix
    ./bash.nix
    ./git.nix
    ./home_packages.nix
  ];

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
