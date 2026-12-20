{ config, pkgs, ... }:

{
programs.neovim = {
  enable = true;
  defaultEditor = true;
  viAlias = true;
  vimAlias = true;
};

# Link the whole directory (editable only by rebuilding):
xdg.configFile."nvim".source = ./nvim;

# Or, to keep it editable without rebuilding, symlink out-of-store:
# xdg.configFile."nvim".source =
#   config.lib.file.mkOutOfStoreSymlink "/home/you/dotfiles/nvim";
}
