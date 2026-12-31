{ config, pkgs, lib, ... }:

{

programs.yazi = {
  plugins = {
    inherit (pkgs.yaziPlugins) yatline;

    yatline-gruvbox = pkgs.fetchFromGitHub {
      owner = "imsi32";
      repo = "yatline-gruvbox.yazi";
      rev = "main";        # better: pin a commit hash
      hash = lib.fakeHash; # replace with the "got:" value
    };
  };

  initLua = ''
    local gruvbox = require("yatline-gruvbox"):setup("dark")

    local function str(name)
      return { type = "string", custom = false, name = name }
    end

    require("yatline"):setup({
      theme = gruvbox,

      header_line = {
        left = {
          section_a = { { type = "line", custom = false, name = "tabs", params = { "left" } } },
          section_b = {},
          section_c = {},
        },
        right = { section_a = {}, section_b = {}, section_c = {} },
      },

      status_line = {
        left = {
          section_a = { str("tab_mode") },
          section_b = { str("hovered_size") },
          section_c = { str("hovered_name") },
        },
        right = {
          section_a = { str("cursor_position") },
          section_b = { str("cursor_percentage") },
          section_c = {},
        },
      },
    })
  '';
};

}
