{ config, pkgs, ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      colors = {
        primary = {
          background = "#041d20";
          foreground = "#93a1a1";
        };
        normal = {
          black   = "#324a4d";
          red     = "#e66533";
          green   = "#859900";
          yellow  = "#e4b781";
          blue    = "#839496";
          magenta = "#df769b";
          cyan    = "#839496";
          white   = "#b2cacd";
        };
        bright = {
          black   = "#47686c";
          red     = "#e97749";
          green   = "#859900";
          yellow  = "#e69533";
          blue    = "#93a1a1";
          magenta = "#e798b3";
          cyan    = "#839496";
          white   = "#c1d4d7";
        };
      };
    };
  };
}

