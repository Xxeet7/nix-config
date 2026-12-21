{
  den.aspects.noctalia = {
    nixos = _: {
      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        recommendedServices.enable = false;
      };
      services.upower.enable = true;
      services.gvfs.enable = true;
    };

    homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        luciole
      ];

      programs.noctalia = {
        enable = true;
        checkConfig = true;
        settings = {
          plugins = {
            enabled = [
              "noctalia/kaomoji"
              "noctalia/notes"
              "noctalia/umbriel-companion"
              "prponkshe/umbriel-displays"
              "tjswysqh-afk/zellij-provider"
              "gabedunn/voxtype"
              "barrulus/umbriel-shaders"
            ];
          };

          plugin_settings = {
            "gabedunn/voxtype" = {
              osd_enabled = true;
            };
            "noctalia/umbriel-companion" = {
              display_mode = "submap";
            };
          };

          audio = {
            enable_overdrive = true;
            spectrum_frame_rate = 30;
          };

          idle = {
            behavior_order = [
              "screen-off"
              "lock"
              "lock-and-suspend"
            ];
            behavior = {
              lock = {
                action = "lock";
                enabled = true;
                timeout = 180;
              };
              lock-and-suspend = {
                action = "suspend";
                enabled = true;
                lock_before_suspend = false;
                timeout = 300;
              };
              screen-off = {
                action = "screen_off";
                enabled = true;
                timeout = 120;
              };
            };
          };

          bar = {
            default = {
              center = [
                "nightlight"
                "caffeine"
                "clock"
                "input_volume"
                "output_volume"
              ];
              concave_edge_corners = false;
              end = [
                "privacy"
                "tray"
                "notifications"
                "clipboard"
                "network"
                "bluetooth"
                "default_spacer"
                "battery"
              ];
              start = [
                "workspaces"
                "default_spacer"
                "taskbar"
                "default_spacer"
                "bar"
                "bar_2"
                "shaders_bar"
              ];
            };
          };

          battery = {
            warning_threshold = 20;
          };

          brightness = {
            minimum_brightness = 0.05;
          };

          location = {
            custom_schedule = true;
            sunrise = "07:00";
            sunset = "17:00";
          };

          nightlight = {
            enabled = true;
            temperature_night = 2500;
          };

          notification = {
            layer = "overlay";
          };

          shell = {
            circular_avatar = false;
            polkit_agent = true;

            launcher = {
              categories = false;
              fetch_exchange_rates = false;
              layout = "simple";
              track_usage = false;
            };

            screenshot = {
              annotate = true;
              confirm_region = true;
            };

            window_switcher = {
              style = "compact";
              mru = true;
              show_all_outputs = false;
            };

            session = {
              actions = [
                {
                  action = "lock";
                  countdown_seconds = 0.0;
                  enabled = true;
                  shortcut = "1";
                  variant = "default";
                }
                {
                  action = "lock_and_suspend";
                  countdown_seconds = 0.0;
                  enabled = true;
                  shortcut = "2";
                  variant = "default";
                }
                {
                  action = "command";
                  command = "systemctl hibernate";
                  countdown_seconds = 0.0;
                  enabled = true;
                  glyph = "hibernate";
                  label = "Hibernate";
                  shortcut = "3";
                  variant = "default";
                }
                {
                  action = "logout";
                  countdown_seconds = 0.0;
                  enabled = true;
                  shortcut = "4";
                  variant = "default";
                }
                {
                  action = "reboot";
                  countdown_seconds = 0.0;
                  enabled = true;
                  shortcut = "5";
                  variant = "default";
                }
                {
                  action = "shutdown";
                  countdown_seconds = 0.0;
                  enabled = true;
                  shortcut = "6";
                  variant = "destructive";
                }
              ];
            };
          };

          theme = {
            mode = "dark";
          };

          widget = {
            clock = {
              actions = {
                left = "panel-toggle control-center home";
              };
            };
            default_spacer = {
              type = "spacer";
            };
            launcher = {
              enabled = false;
            };
            network = {
              show_label = false;
            };
            session = {
              enabled = false;
            };
            bar = {
              type = "prponkshe/umbriel-displays:bar";
            };
            bar_2 = {
              type = "noctalia/umbriel-companion:bar";
            };
            shaders_bar = {
              type = "barrulus/umbriel-shaders:shaders-bar";
            };
            input_volume = {
              show_label = false;
            };
            output_volume = {
              show_label = false;
            };
          };
        };
      };
    };
  };
}
