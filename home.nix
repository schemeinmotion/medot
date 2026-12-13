{ config, pkgs, ... }:

{
  home.username = "blue";
  home.homeDirectory = "/home/blue";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    brave
    vscode
    obsidian
    anki
    qbittorrent
    neovim
    vimPlugins.LazyVim
    bun
    wget
    htop
    unzip
    tree
    btop
    fastfetch
    libreoffice-qt
    jdk21
    maven
    gradle
    jetbrains.idea
    poppler-utils
    ueberzugpp
    unrar
    go
    gopls
    stdenv.cc
    python3
    python3Packages.pip
    fastfetch
    nmap
    rpi-imager
    virt-manager
    virt-viewer
    brightnessctl
    flameshot
    grim
    slurp
    wl-clipboard
    pdfcraft
    wordcraft
    gridcraft
    deckcraft
    photocraft
    vectorcraft
    figcraft
  ];

  dconf.settings = {
    "org/virt-manager/virt-manager/connections" = {
      autoconnect = [ "qemu:///system" ];
      uris = [ "qemu:///system" ];
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "24";
  };

  home.pointerCursor = {
    enable = true;

    gtk.enable = true;
    x11.enable = true;

    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
  };

  gtk = {
    enable = true;

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting ""
    '';
  };

  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Dark+";
      font-size = 11;
      cursor-style = "block";
      shell-integration-features = "no-cursor";
      background-opacity = 0.95;
      background-blur-radius = 20;
      window-decoration = false; 
    };
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      format = "$directory$nix_shell$git_branch$cmd_duration$character";
      add_newline = false;

      cmd_duration = {
        min_time = 2750;
        format = "[$duration]($style) ";
        style = "yellow bold";
      };

      character = {
        success_symbol = "[🌲🐦🫐](bold green)";
        error_symbol = "[🍁🦩🐞](bold red)";
      };

      nix_shell = {
        symbol = "❄️ ";
        format = "via [$symbol$state]($style) ";
        style = "bold blue";
      };

      git_branch = {
        symbol = " ";
        style = "bold purple";
        format = "[$symbol$branch]($style) ";
      };
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "schememaster333";
        email = "schememaster333@gmail.com";
      };
      core = {
        editor = "nvim";
      };
      alias = {
        la = "log --graph --oneline --decorate --all";
        last = "log -1 HEAD";
      };
      init = {
        defaultBranch = "main";
      };
    };
  };

  programs.mpv = {
    enable = true;

    config = {
      sub-auto = "all";
      target-colorspace-hint = "no";
    };

    bindings = {
      "alt+j" = "add sub-scale +0.1";
      "alt+k" = "add sub-scale -0.1";
    };
  };

  programs.tmux = {
    enable = true;

    extraConfig = ''
      # hi there

      set-option -g default-shell ${pkgs.fish}/bin/fish

      # This ensures images are cleared when you switch panes
      set -g visual-activity off
      # Allow programs to bypass tmux and talk to Ghostty directly
      set -g allow-passthrough on

      # Ensure tmux identifies as a modern terminal
      set -g default-terminal "xterm-ghostty"
      set -ga update-environment TERM
      set -ga update-environment TERM_PROGRAM
      set -as terminal-overrides ',xterm-ghostty:RGBA'

      set -g prefix C-a
      unbind C-b
      bind C-a send-prefix

      set -g history-limit 10000
      set -g mouse on
      set -s escape-time 0

      set -g base-index 1
      setw -g pane-base-index 1
      setw -g automatic-rename on

      set -g status-style bg=#171717,fg=white
      set -g status-left '#[fg=#2563eb,bold]   '
      setw -g window-status-current-style bg=#171717,fg=#2563eb,bold
      setw -g window-status-style bg=default,fg=white
      set -g status-right-length 100
      set -g status-right '#[fg=#059669]Only advance, stop at nothing to advance #[fg=yellow]%Y-%m-%d #[fg=#9333ea]%H:%M'

      bind c new-window -c "#{pane_current_path}"
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      unbind '"'
      unbind %

      bind r source-file ~/.tmux.conf \; display "Config Reloaded!"

      bind -n M-Left select-pane -L
      bind -n M-Right select-pane -R
      bind -n M-Up select-pane -U
      bind -n M-Down select-pane -D
    '';
  };

  programs.zathura = {
    enable = true;
  };

  programs.ranger = {
    enable = true;
    package = pkgs.ranger.override { 
      python3Packages = pkgs.python3Packages; 
    };
    extraPackages = with pkgs; [
      python3Packages.pillow
    ];
    settings = {
      preview_images = true;
      preview_images_method = "kitty";
    };
  };

  home.file.".config/ranger/scope.sh".text = ''
    #!/usr/bin/env bash

    set -o noclobber -o noglob -o nounset -o pipefail
    IFS=$'\n'

    case "$mimetype" in
      application/pdf)
        if [ "$preview_images" = "True" ]; then
          pdftoppm -f 1 -l 1 -scale-to-x 1200 -scale-to-y -1 -singlefile -jpeg -- "$FILE_PATH" "''${IMAGE_CACHE_PATH%.*}" && exit 6
        fi
        exit 1;;
    esac
  '';

  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "github.com" = {
        HostName = "github.com";
        User = "schemeinmotion";
        IdentityFile = "~/.ssh/schemeinmotion";
      };
    };
  };

  programs.wofi = {
    enable = true;
    # Optional: Configure default settings mapped to ~/.config/wofi/config
    settings = {
      width = 600;
      height = 300;
      location = "center";
      show_icons = true;
      term = "kitty";
      allow_markup = true;
      insensitive = true;
      prompt = "Search Apps...";
    };

    # Optional: Custom CSS styling mapped to ~/.config/wofi/style.css
    style = ''
      window {
        background-color: #1a1b26;
        border: 2px solid #7aa2f7;
        border-radius: 12px;
        color: #acb0d0;
        font-family: monospace;
        font-size: 14px;
      }

      #input {
        margin: 15px;
        padding: 8px 12px;
        border: none;
        border-radius: 8px;
        background-color: #24283b;
        color: #c0caf5;
      }

      #inner-box {
        margin: 0px 15px 15px 15px;
        background-color: transparent;
      }

      #outer-box {
        background-color: transparent;
      }

      #entry {
        padding: 8px 12px;
        border-radius: 6px;
      }

      #entry:selected {
        background-color: #3b4261;
        color: #7aa2f7;
      }
    '';
  };

  services.wayle = {
    enable = true;
    autoInstallDependencies = true;

    # nix-instantiate --eval --expr 'builtins.fromTOML (builtins.readFile ./config.toml)' | nixfmt
    settings = {
      bar = {
        bg = "transparent";
        button-rounding = "lg";
        button-variant = "basic";
        layout = [
          {
            center = [
              "clock"
              "notifications"
            ];
            left = [
              "dashboard"
              "hyprland-workspaces"
            ];
            monitor = "eDP-1";
            right = [
              "volume"
              "brightness"
              "network"
              "bluetooth"
              "battery"
              "dashboard"
            ];
            show = true;
          }
        ];
        scale = 0.7;
      };
      modules = {
        clock = {
          dropdown-show-seconds = false;
          format = "%H:%M:%S";
        };
      };
      osd = {
        monitor = "eDP-1";
      };
      styling = {
        palette = {
          bg = "#0a0a0a";
          blue = "#33b1ff";
          elevated = "#1f1f1f";
          fg = "#f2f4f8";
          fg-muted = "#a8aab1";
          green = "#25be6a";
          primary = "#78a9ff";
          red = "#ee5396";
          surface = "#161616";
          yellow = "#08bdba";
        };
        scale = 0.85;
        theme-provider = "wayle";
      };
      wallpaper = {
        engine-enabled = true;
        cycling-same-image = true;
        monitors = [
          {
            fit-mode = "fill";
            name = "eDP-1";
            wallpaper = "/home/blue/Pictures/wallpaper/wall1.png";
          }
        ];
      };
    };
  };



  wayland.windowManager.hyprland = {
    enable = true;

    package = null;
    portalPackage = null;

    # UWSM handles the graphical session.
    systemd.enable = false;

    configType = "lua";
    extraConfig = builtins.readFile ./hypr/hyprland.lua;
  };

  programs.kitty = {
    enable = true;

    settings = {
      background = "#0a0a0a";
      background_opacity = "0.85";
      background_blur = 20;

      # Font
      font_family = "JetBrains Mono";
      font_size = 11;

      # Window
      window_padding_width = 3;
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;

      # Cursor
      cursor_shape = "block";
      cursor_blink_interval = 0;

      # Scrollback
      scrollback_lines = 10000;

      # Performance
      repaint_delay = 10;
      input_delay = 0;
      sync_to_monitor = "yes";

      # Bell
      enable_audio_bell = "no";
      visual_bell_duration = 0;

      # URL
      url_style = "curly";

      # Tabs
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";

      # Shell integration
      shell_integration = "enabled";

      # Clipboard
      clipboard_control = "write-clipboard write-primary read-clipboard-ask read-primary-ask";
    };
  };
}
