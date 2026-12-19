{ config, pkgs, ... }:

{

  home.packages = [
    (pkgs.writeShellScriptBin "start-dwl" ''
    exec dwl -s 'sh -c "waybar & wait"'
    '')
    ];

}
