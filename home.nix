{
  config,
  osConfig,
  lib,
  pkgs,
  inputs,
  ...
}:

{
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;

  imports = [
    inputs.noctalia.homeModules.default
    inputs.nixvim.homeModules.default
  ];

  # yazi
  programs.yazi.enable = true;

  # default editor
  programs.bash.enable = true;

  #input methods
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = [
        pkgs.fcitx5-mozc
        pkgs.qt6Packages.fcitx5-chinese-addons
        pkgs.fcitx5-gtk
      ];

      settings.globalOptions = {
        "Hotkey/EnumerateForwardKeys"."0" = "Super+space";
      };

      settings.inputMethod = {
        GroupOrder."0" = "Default";
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "mozc";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "mozc";
        "Groups/0/Items/2".Name = "pinyin";
      };
    };
  };

  # default apps
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "image/png" = "imv.desktop";
      "image/jpeg" = "imv.desktop";
      "application/pdf" = "org.pwmnt.zathura.desktop";
      "video/mp4" = "mpv.desktop";
    };
  };

  # alacritty config
  programs.alacritty = {
    enable = true;
    settings.general.import = [ "~/.config/alacritty/themes/noctalia.toml" ];
  };

  # kitty config
  programs.kitty = {
    enable = true;
    settings.include = "~/.config/kitty/themes/noctalia.conf";
    settings.confirm_os_window_close = 0;
  };

  # nixvim config
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
    vimdiffAlias = true;
    nixpkgs.source = inputs.nixpkgs;
    imports = [ ./neovim.nix ];
  };

  # noctalia config
  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      theme = {
        mode = "light";
        source = "wallpaper";
        wallpaper_scheme = "faithful";

        address = "Newcastle, UK";

        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "alacritty" ];
        };
      };

      wallpaper = {
        enabled = true;
        default.path = "~/Pictures/bg.png";
      };

      font_family = "Zpix";
    };
  };

  # niri config
  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = true;

    settings = {
      prefer-no-csd = { };
      screenshot-path = "${config.xdg.userDirs.pictures}/screenshots/%Y-%m-%d_%H-%M-%S.png";
    };

    settings.cursor = {
      xcursor-size = 30;
      hide-after-inactive-ms = 15000;
    };

    settings.input = {
      warp-mouse-to-focus = { };
      focus-follows-mouse._props.max-scroll-amount = "2%";

      keyboard = {
        numlock = { };
      };

      mouse.accel-profile = "flat";

      keyboard.xkb = {
        layout = osConfig.services.xserver.xkb.layout;
        options = osConfig.services.xserver.xkb.options;
      };

      tablet.map-to-output = "HDMI-A-3";
    };

    settings.overview.workspace-shadow = {
      off = { };
    };

    settings.layout = {
      gaps = 10;
      center-focused-column = "never";
      background-color = "#dcd7ba";
      default-column-width.proportion = 0.5;
      focus-ring.off = { };

      border = {
        width = 2;
        active-color = "#e6c384";
        inactive-color = "#727169";
        urgent-color = "#e82424";
      };

      insert-hint.color = "#7aa89f";

      shadow = {
        on = { };
        softness = 30;
        spread = 5;
        color = "#090618";
      };

      preset-column-widths._children = [
        { proportion = 0.33333; }
        { proportion = 0.50000; }
        { proportion = 0.66666; }
      ];
    };

    settings.hotkey-overlay = {
      skip-at-startup = { };
    };

    settings.binds = {
      "Mod+O".toggle-overview = { };
      "Mod+S".screenshot = { };

      "Mod+Return".spawn = lib.getExe pkgs.kitty;
      "Mod+B".spawn = lib.getExe pkgs.firefox;
      #"Mod+D".spawn-sh = "${lib.getExe pkgs.rofi} -show drun";
      "Mod+D".spawn-sh = "noctalia msg panel-toggle launcher";
      "Mod+E".spawn-sh = "${lib.getExe pkgs.alacritty} -e yazi";

      "Mod+F".maximize-column = { };
      "Mod+Shift+F".fullscreen-window = { };

      "Mod+Q".close-window = { };
      "Mod+Shift+Q".quit = { };

      "Mod+H".focus-column-left = { };
      "Mod+L".focus-column-right = { };
      "Mod+J".focus-window-or-workspace-down = { };
      "Mod+K".focus-window-or-workspace-up = { };

      "Mod+1".focus-workspace = 1;
      "Mod+2".focus-workspace = 2;
      "Mod+3".focus-workspace = 3;
      "Mod+4".focus-workspace = 4;
      "Mod+5".focus-workspace = 5;
      "Mod+6".focus-workspace = 6;
      "Mod+7".focus-workspace = 7;
      "Mod+8".focus-workspace = 8;
      "Mod+9".focus-workspace = 9;

      "Mod+Shift+1".move-column-to-workspace = 1;
      "Mod+Shift+2".move-column-to-workspace = 2;
      "Mod+Shift+3".move-column-to-workspace = 3;
      "Mod+Shift+4".move-column-to-workspace = 4;
      "Mod+Shift+5".move-column-to-workspace = 5;
      "Mod+Shift+6".move-column-to-workspace = 6;
      "Mod+Shift+7".move-column-to-workspace = 7;
      "Mod+Shift+8".move-column-to-workspace = 8;
      "Mod+Shift+9".move-column-to-workspace = 9;
    };

    settings._children = [
      {
        window-rule = {
          geometry-corner-radius = 10;
          clip-to-geometry = true;
        };

        layer-rule = {
          match._props.namespace = "^noctalia-backdrop";
          place-within-backdrop = true;
        };
      }

      {
        output = {
          _args = [ "DP-1" ];
          mode = "1920x1080@240.001";
          position._props = {
            x = 0;
            y = 0;
          };
          focus-at-startup = { };
        };
      }

      # drawing tablet, directly below DP-1
      {
        output = {
          _args = [ "HDMI-A-3" ];
          position._props = {
            x = 300;
            y = 1080;
          };
        };
      }

      # old primary, directly right of DP-1
      {
        output = {
          _args = [ "HDMI-A-2" ];
          position._props = {
            x = 1920;
            y = 0;
          };
        };
      }
    ];
  };
}
