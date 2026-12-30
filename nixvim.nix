{ config, pkgs, inputs, ... }:

{

  imports = [ inputs.nixvim.homeModules.nixvim ];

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


}
