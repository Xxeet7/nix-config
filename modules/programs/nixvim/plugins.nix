{
  den.aspects.nixvim_plugins = {
    homeManager =
      { pkgs, ... }:
      {
        programs.nixvim =
          { lib, ... }:
          {
            plugins = {
              lz-n = {
                enable = true;
              };

              mini = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
                modules = {
                  surround = { };
                  splitjoin = { };
                  align = { };
                  operators = { };
                  move = { };
                };
              };

              mini-basics = {
                enable = true;
                settings = {
                  autocommands = {
                    basic = true;
                    relnum_in_visual_mode = true;
                  };
                  mappings = {
                    basic = true;
                    move_with_alt = true;
                    option_toggle_prefix = "\\";
                    windows = true;
                  };
                  options = {
                    basic = true;
                    extra_ui = true;
                    win_borders = "auto";
                  };
                  silent = false;
                };
              };
              mini-statusline = {
                enable = true;
              };
              mini-notify = {
                enable = true;
              };
              mini-files = {
                enable = true;
                settings = {
                  windows = {
                    width_focus = 30;
                    width_nofocus = 10;
                  };
                };
              };
              mini-tabline = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                ];
              };
              mini-jump2d = {
                enable = true;
                settings = {
                  mappings = {
                    start_jumping = "f";
                  };
                  hooks = {
                    after_jump = lib.nixvim.mkRaw ''
                      	    function()
                      	    vim.api.nvim_input("zz")
                      	    end
                      	    '';
                  };
                };
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };
              mini-cmdline = {
                enable = true;
                lazyLoad.settings.event = [ "CmdlineEnter" ];
              };

              web-devicons = {
                enable = true;
              };

              which-key = {
                enable = true;
                settings = {
                  win.border = "single";
                };
              };

              telescope = {
                enable = true;
                settings = {
                  defaults = {
                    preview = {
                      hide_on_startup = true;
                    };
                    mappings = {
                      i = {
                        "<Esc>" = lib.nixvim.mkRaw "require('telescope.actions').close";
                        "<M-p>" = lib.nixvim.mkRaw "require('telescope.actions.layout').toggle_preview";
                      };
                      n = {
                        "<M-p>" = lib.nixvim.mkRaw "require('telescope.actions.layout').toggle_preview";
                      };
                    };
                  };
                };
                lazyLoad.settings.cmd = "Telescope";
              };

              yazi = {
                enable = true;
                settings = {
                  keymaps = {
                    change_working_directory = "<S-CR>";
                  };
                };
                lazyLoad.settings.cmd = "Yazi";
              };

              cutlass-nvim = {
                enable = true;
                settings = {
                  cut_key = "x";
                  override_del = true;
                };
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              undotree = {
                enable = true;
                settings = {
                  autoOpenDiff = true;
                  focusOnToggle = true;
                };
                lazyLoad.settings.cmd = "UndotreeToggle";
              };

              gitsigns = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              blink-ripgrep = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };
              friendly-snippets = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };
              lspkind = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };
              blink-pairs = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };
              blink-cmp = {
                enable = true;
                settings = {
                  enabled.__raw = ''
                                  	    function() return not vim.tbl_contains({
                    			    "typr"
                                  	    }, vim.bo.filetype) end
                                  	    '';
                  cmdline.enabled = false;
                  completion.menu.draw.columns.__raw =
                    "{ { 'kind_icon' }, { 'label', 'label_description', gap = 1 }, { 'kind' } }";
                  completion.menu.draw.components.kind_icon.text.__raw = ''
                                  	    function(ctx)
                    		    return require('lspkind').symbol_map[ctx.kind] or ""
                    		    end
                                  	    '';
                  completion.documentation.auto_show = false;
                  signature.enabled = true;
                  sources = {
                    default = [
                      "lsp"
                      "path"
                      "snippets"
                      "buffer"
                      "ripgrep"
                    ];
                    providers = {
                      buffer.score_offset = -7;
                      lsp.fallbacks = [ ];
                      ripgrep = {
                        async = true;
                        module = "blink-ripgrep";
                        name = "Ripgrep";
                        score_offset = 100;
                        opts = {
                          prefix_min_len = 3;
                          context_size = 5;
                          max_filesize = "1M";
                          project_root_marker = ".git";
                          project_root_fallback = true;
                          search_casing = "--ignore-case";
                          additional_rg_options = { };
                          fallback_to_regex_highlighting = true;
                          ignore_paths = { };
                          additional_paths = { };
                          debug = false;
                          backend = {
                            use = "gitgrep-or-ripgrep";
                          };
                        };
                      };
                    };
                  };
                };
                lazyLoad.settings.event = [ "InsertEnter" ];
              };

              schemastore.enable = true;

              startify = {
                enable = true;
                settings = {
                  enable_unsafe = true;
                  padding_left.__raw = ''
                    (function()
                      local content_width = 40
                      local win_width = vim.o.columns
                      return math.max(0, math.floor((win_width - content_width) / 2))
                    end)()
                  '';
                  lists = [
                    {
                      type = "commands";
                    }
                  ];
                  commands = [
                    [
                      "Find files"
                      "Telescope find_files"
                    ]
                    [
                      "Recent files"
                      "Telescope oldfiles"
                    ]
                    [
                      "Open Yazi"
                      "Yazi cwd"
                    ]
                  ];
                  custom_indices = [
                    "a"
                    "s"
                    "d"
                    "g"
                    "h"
                    "l"
                  ];
                };
              };

              ccc = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              faster = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              auto-save = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              comment-box = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              nerdy = {
                enable = true;
                enableTelescope = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              showkeys = {
                enable = true;
                lazyLoad.settings.cmd = "ShowkeysToggle";
              };

              neoclip = {
                enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              neogit = {
                enable = true;
                lazyLoad.settings.cmd = [
                  "Neogit"
                  "NeogitLogCurrent"
                  "NeogitCommit"
                ];
              };

              wakatime.enable = true;

              sidekick = {
                enable = true;
                settings = {
                  nes.enabled = false;
                };
                lazyLoad.settings.cmd = "Sidekick";
              };

              treesitter = {
                enable = true;
                highlight.enable = true;
                indent.enable = false;
                folding.enable = true;
                lazyLoad.settings.event = [
                  "BufAdd"
                  "BufEnter"
                ];
              };

              ts-autotag = {
                enable = true;
                lazyLoad.settings.event = [ "InsertEnter" ];
              };

              neotab = {
                enable = true;
                lazyLoad.settings.event = [ "InsertEnter" ];
              };

              gitignore = {
                enable = true;
                lazyLoad.settings.before.__raw = ''
                  function()
                    require('lz.n').trigger_load('telescope.nvim')
                  end
                '';
                lazyLoad.settings.cmd = [ "Gitignore" ];
              };

              spectre = {
                enable = true;
              };

              conflict = {
                enable = true;
              };

              diffview = {
                enable = true;
              };

              multicursor = {
                enable = true;
              };

              render-markdown = {
                enable = true;
                lazyLoad.settings.ft = [ "markdown" ];
              };

              vim-suda = {
                enable = true;
                lazyLoad.settings.cmd = [
                  "SudaRead"
                  "SudaWrite"
                ];
              };

              vimade = {
                enable = true;
                settings = {
                  recipe = [
                    "duo"
                    { animate = false; }
                  ];
                };
                lazyLoad.settings.event = [
                  "VimEnter"
                ];
              };

              direnv = {
                enable = true;
                lazyLoad.settings.event = [
                  "VimEnter"
                ];
              };
            };

            extraPlugins =
              let
                floaterm = pkgs.vimUtils.buildVimPlugin {
                  name = "floaterm";
                  src = pkgs.fetchFromGitHub {
                    owner = "nvzone";
                    repo = "floaterm";
                    rev = "fc2efaf25eeefcb33177d5807c0c745e125cf293";
                    hash = "sha256-kTjE44pp02ZEJUp42p459l4WQA8oQ9SU8AuCxXFYm/k=";
                  };
                  doCheck = false;
                };
              in
              [
                pkgs.vimPlugins.nvzone-typr

                {
                  plugin = floaterm;
                }
              ];

            plugins.lz-n.plugins = [
              {
                __unkeyed-1 = "typr";
                lazy = true;
                after.__raw = ''
                  		require("typr").setup({
                  			insert_on_start = true,
                  		})
                  		'';
              }

              {
                __unkeyed-1 = "floaterm";
                lazy = true;
                after.__raw = ''
                          	      require("floaterm").setup({
                  			    border = true,
                          		    size = { h = 80, w = 80 },
                          		    mappings = {
                          		      term = function(buf)
                          			vim.keymap.set({ "n", "t" }, "<C-a>", function()
                          			  require("floaterm.api").new_term()
                          			end, { buffer = buf })
                          		      end,
                          		    },
                          		  })
                      		'';
              }
            ];
          };
      };
  };
}
