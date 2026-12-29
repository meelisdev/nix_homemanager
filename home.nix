{ config, pkgs, ... }:

{

  home.username = "meelis";
  home.homeDirectory = "/home/meelis";

  home.stateVersion = "26.11";

  
#  home.sessionVariables = {
#     EDITOR = "nvim";
#  };
#  xdg.configFile."config.kdl".source =
#  pkgs.runCommand "niri-config-checked"
#    {
#      nativeBuildInputs = [ pkgs.niri ];
#    }
#    ''
#      niri validate --config ${./config.kdl}
#      cp ${./config.kdl} $out
#    '';

  imports = [
    ./alacritty.nix
    ./kitty.nix
    ./niri.nix
    ./yazi.nix
#    ./nvim.nix
#    ./hyprland.nix
#   ./dms.nix
#    ./nvim.nix
#    ./i3.nix
#    ./polybar.nix
  ];

  programs.keepassxc.enable = true;

  programs.nixvim = {
    enable = true;
    vimAlias = true;
    defaultEditor = true;
    opts = {
      number = true;
      relativenumber = true;
      };

    colorschemes.catppuccin = {
      enable = true;
      settings = {
        flavour = "mocha";
	transparent_background = true;
	};
     };

   plugins = {
     vimwiki = {
       enable = true;
       settings = {
         list = [
         {
         path = "~/vimwiki";
         }
         ];
         global_ext = 0;
         };

    };

     telescope = {

       enable = true;
       extensions.fzf-native.enable = true; # faster fuzzy matching
       keymaps = {
        "<leader>ff" = "find_files";
        "<leader>fg" = "live_grep";
        "<leader>fb" = "buffers";
        "<leader>fh" = "help_tags";
      };
     };

    lsp = {
      enable = true;
      servers = {
        nil_ls.enable = true;
        nixd.enable = true;

        };
    };

  };

  };

   programs.git = {
    enable = true;
    settings.user = {
      name = "meelisdev";
      email = "meeliskriiva@gmail.com";
    };
  };

  home.packages = [ pkgs.fastfetch ];
  

  programs.bash = {
  	enable = true;
	initExtra = ''
	fastfetch -l NixOS2
	'';
      };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
#  xdg.configFile."config.kdl".source = ./config.kdl;
}
