{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.niri = {
    pkgs,
    lib,
    config,
    ...
  }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
  };
  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      # extraSettings = [{include = [{optional = true;} "~/.config/niri/colors.kdl"];}];
      settings = {
        spawn-at-startup = [
          "noctalia"
          "discord"
          "steam"
          "coolercontrol"
        ];
        input = {
          focus-follows-mouse = _: {
            props.max-scroll-amount = "0%";
          };

          keyboard = {
            xkb = {
              layout = "no";
            };
            repeat-rate = 40;
            repeat-delay = 250;
          };

          touchpad = {
            natural-scroll = _: {};
            tap = _: {};
          };

          mouse = {
            accel-profile = "flat";
          };

          tablet = {
            map-to-output = "DP-2";
          };
        };

        gestures.hot-corners.off = _: {};

        cursor.xcursor-theme = "Adwaita";
        outputs = {
          "DP-1" = {
            focus-at-startup = _: {};
            layout.default-column-width = {proportion = 0.666667;};
            mode = "2560x1440@164.999";
            position = _: {
              props = {
                x = 0;
                y = 0;
              };
              # props = {
              #   x = 440;
              #   y = -1440;
              # };
            };
          };

          # "DP-2" = {
          #   layout.default-column-width = {proportion = 0.5;};
          #   focus-at-startup = _: {};
          #   mode = "3440x1440@174.962";
          #   position = _: {
          #     props = {
          #       x = 0;
          #       y = 0;
          #     };
          #   };
          # };
          "DP-2" = {
            focus-at-startup = _: {};
            layout.default-column-width = {proportion = 1.0;};
            mode = "1920x1080@143.981";
            transform = "90";
            position = _: {
              props = {
                x = -1080;
                y = 0;
              };
            };
          };
        };

        prefer-no-csd = _: {};
        hotkey-overlay.skip-at-startup = _: {};

        blur = {
            passes = 3;
            offset = 3.0;
            noise = 0.02;
            saturation = 1.5;
        };

        layout = {
          gaps = 22;
          background-color = "transparent";
          preset-column-widths = [
            {proportion = 0.666667;}
            {proportion = 0.5;}
            {proportion = 0.333333;}
          ];
          focus-ring.off = _: {};

          border = {
            on = _: {};
            width = 2;
            active-color = "#404040";
            inactive-color = "#000000";
          };
          shadow = {
            on = _: {};
            softness = 0;
            spread = 0;
            offset = _: {
              props = {
                x=9;
                y=9;
              };
            };
            color = "#000000";            
            inactive-color = "#000000";
          };
          always-center-single-column = _: {};
        };

        window-rules = [
          {
            clip-to-geometry = true;
          }
          # {
          #   matches = [ { is-active = false; } ];
          #   opacity = 0.80;
          #   background-effect.blur = true;
          #   background-effect.xray = true;
          # }
          # {
          #   matches = [{app-id = "^kitty$"; is-active = true;}];
          #   opacity = 0.95;
          #   background-effect.blur = true;
          #   background-effect.xray = true;
          # }
          {
            matches = [{app-id = "^kitty$";}];
            opacity = 0.95;
            background-effect.blur = true;
            background-effect.xray = true;
          }
          {
            matches = [{app-id = "^foot$";}];
            opacity = 0.95;
            background-effect.blur = true;
            background-effect.xray = true;
          }
          {
            matches = [
              {
                app-id = "steam";
                title = "^notificationtoasts_\d+_desktop$";
              }
            ];
            default-floating-position = _: {
              props = {
                x = 10;
                y = 10;
                relative-to = "bottom-right";
              };
            };
          }
        ];

        layer-rules = [
          {
            matches = [{namespace = "^noctalia-backdrop";}];
            place-within-backdrop = true;
          }
        ];

        xwayland-satellite.path =
          lib.getExe pkgs.xwayland-satellite;

        binds = {
          "Mod+S".spawn-sh = "noctalia msg panel-toggle launcher";
          # "Mod+S".spawn-sh = "${lib.getExe self'.packages.myRofi} -show run";
          # "Mod+S".spawn-sh = "pkill fuzzel || fuzzel";
          # "Mod+P".spawn-sh = "pkill wlogout || wlogout";
          "Mod+P".spawn-sh = "noctalia msg panel-toggle session";
          "Mod+M".spawn-sh = "${lib.getExe pkgs.wooz} --invert-scroll";
          "Mod+Shift+Return".spawn-sh = lib.getExe pkgs.kitty;
          "Mod+Return".spawn-sh = lib.getExe pkgs.foot;
          "Mod+E".spawn-sh = "${lib.getExe pkgs.nautilus} --new-window";
          "Mod+Q".close-window = _: {};
          "Mod+alt+Z".spawn-sh = "app.zen_browser.zen";
          "Mod+Z".spawn-sh = "librewolf";

          "Mod+F".maximize-column = _: {};
          "Mod+G".fullscreen-window = _: {};
          "Mod+Shift+F".toggle-window-floating = _: {};
          "Mod+Ctrl+F".expand-column-to-available-width = _: {};
          "Mod+C".center-column = _: {};
          "Mod+W".toggle-column-tabbed-display = _: {};
          "Mod+R".switch-preset-column-width = _: {};
          "Mod+O".toggle-overview = _: {};

          "Mod+H".focus-column-left-or-last = _: {};
          "Mod+L".focus-column-right-or-first = _: {};
          "Mod+K".focus-window-or-workspace-up = _: {};
          "Mod+J".focus-window-or-workspace-down = _: {};

          "Mod+Left".focus-column-left = _: {};
          "Mod+Right".focus-column-right = _: {};
          "Mod+Up".focus-window-up = _: {};
          "Mod+Down".focus-window-down = _: {};

          "Mod+Comma".consume-or-expel-window-left = _: {};
          "Mod+Period".consume-or-expel-window-right = _: {};

          "Mod+Y".focus-monitor-next = _: {};

          "Mod+Shift+Y".move-window-to-monitor-next = _: {};

          "Mod+Shift+H".move-column-left = _: {};
          "Mod+Shift+L".move-column-right = _: {};
          "Mod+Shift+K".move-window-up-or-to-workspace-up = _: {};
          "Mod+Shift+J".move-window-down-or-to-workspace-down = _: {};

          "Mod+1".focus-workspace = 1;
          "Mod+2".focus-workspace = 2;
          "Mod+3".focus-workspace = 3;
          "Mod+4".focus-workspace = 4;
          "Mod+5".focus-workspace = 5;
          "Mod+6".focus-workspace = 6;
          "Mod+7".focus-workspace = 7;
          "Mod+8".focus-workspace = 8;
          "Mod+9".focus-workspace = 9;
          "Mod+0".focus-workspace = 10;

          "Mod+Shift+1".move-column-to-workspace = 1;
          "Mod+Shift+2".move-column-to-workspace = 2;
          "Mod+Shift+3".move-column-to-workspace = 3;
          "Mod+Shift+4".move-column-to-workspace = 4;
          "Mod+Shift+5".move-column-to-workspace = 5;
          "Mod+Shift+6".move-column-to-workspace = 6;
          "Mod+Shift+7".move-column-to-workspace = 7;
          "Mod+Shift+8".move-column-to-workspace = 8;
          "Mod+Shift+9".move-column-to-workspace = 9;
          "Mod+Shift+0".move-column-to-workspace = 10;

          "Mod+WheelScrollDown".focus-column-left = _: {};
          "Mod+WheelScrollUp".focus-column-right = _: {};
          "Mod+Ctrl+WheelScrollDown".focus-workspace-down = _: {};
          "Mod+Ctrl+WheelScrollUp".focus-workspace-up = _: {};

          "Print".screenshot-screen = _: {};
          "Mod+Shift+S".screenshot = _: {};
          "Alt+Print".screenshot-window = _: {};
        };
      };
    };
  };
}
