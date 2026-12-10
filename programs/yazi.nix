{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.custom-modules.editors.yazi;
in {
  options.custom-modules.editors.yazi = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable the yazi file browser";
    };

    targetUsers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = ["desktopUser"];
      description = "Users to allowed to use yazi";
    };
  };

  config = lib.mkIf cfg.enable {
    home-manager.users = lib.genAttrs cfg.targetUsers (username: {
      programs.yazi = {
        enable = true;

        plugins = {
          git = pkgs.yaziPlugins.git;
          yatline = pkgs.yaziPlugins.yatline;
          yatline-catppuccin = pkgs.fetchFromGitHub {
            owner = "imsi32";
            repo = "yatline-catppuccin.yazi";
            rev = "6c3f166231d054bd500585b83280258f3941e3af";
            hash = "sha256-NRmXzgRMnjCKbg8V+TuppBRLbP1NAz7taRtYv8C7kqY=";
          };
          yatline-disk-usage = pkgs.fetchFromGitHub {
            owner = "pakhromov";
            repo = "yatline-disk-usage.yazi";
            rev = "77bdde75ba6da9ac585bf0111b03b18974ada862";
            hash = "sha256-VOmQS6IQ1Ik8H9ijOL+OecX4RB0ZREsJToRVKuNVhv4=";
          };
        };

        initLua = ''
                    -- enable inline git status
                    require("git"):setup {
                    -- Order of status signs showing in the linemode
                    order = 1500,
                    }

                    local catppuccin_theme = require("yatline-catppuccin"):setup("macchiato") -- or "latte" | "frappe" | "macchiato"
                    require("yatline"):setup({
                theme = catppuccin_theme,

          	section_separator = { open = "", close = "" },
          	part_separator = { open = "", close = "" },
          	inverse_separator = { open = "", close = "" },

          	padding = { inner = 1, outer = 1 },

          	permissions_t_fg = "green",
          	permissions_r_fg = "yellow",
          	permissions_w_fg = "red",
          	permissions_x_fg = "cyan",
          	permissions_s_fg = "white",

          	tab_width = 20,

          	selected = { icon = "󰻭", fg = "yellow" },
          	copied = { icon = "", fg = "green" },
          	cut = { icon = "", fg = "red" },

          	files = { icon = "", fg = "blue" },
          	filtereds = { icon = "", fg = "magenta" },

          	total = { icon = "󰮍", fg = "yellow" },
          	success = { icon = "", fg = "green" },
          	failed = { icon = "", fg = "red" },

          	show_background = false,

          	display_header_line = true,
          	display_status_line = true,

          	component_positions = { "header", "tab", "status" },

          	header_line = {
          		left = {
          			section_a = {
          				{ type = "line", name = "tabs" },
          			},
          			section_b = {},
          			section_c = {},
          		},
          		right = {
                                section_c = {
                                        { type = "coloreds", custom = false, name = "disk-usage" },
                                },
          			section_a = {
          				{ type = "string", name = "date", params = { "%A, %d %B %Y" } },
          			},
          			section_b = {
          				{ type = "string", name = "date", params = { "%X" } },
          			},
          		},
          	},

          	status_line = {
          		left = {
          			section_a = {
          				{ type = "string", name = "tab_mode" },
          			},
          			section_b = {
          				{ type = "string", name = "hovered_size" },
          			},
          			section_c = {
          				{ type = "string", name = "hovered_path" },
          				{ type = "coloreds", name = "count" },
          			},
          		},
          		right = {
          			section_a = {
          				{ type = "string", name = "cursor_position" },
          			},
          			section_b = {
          				{ type = "string", name = "cursor_percentage" },
          			},
          			section_c = {
          				{ type = "string", name = "hovered_file_extension", params = { true } },
          				{ type = "coloreds", name = "permissions" },
          			},
          		},
          	},
          })
          require("yatline-disk-usage"):setup()

        '';

        settings = {
          mgr = {
            hovered = ''{ fg = " white ", bg = " darkgray ", reversed = false }'';
          };
          plugin = {
            prepend_fetchers = [
              {
                url = "*";
                run = "git";
                group = "git";
              }
              {
                url = "*/";
                run = "git";
                group = "git";
              }
            ];
          };
        };
      };
    });
  };
}
