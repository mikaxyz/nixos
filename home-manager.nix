{ config, pkgs, ... }: {
  # Define the state version (match your system state version)
  home.stateVersion = "26.05";

  imports = [
    ./modules/home/ssh.nix
  ];

  xdg.desktopEntries = {
    webstorm = {
      name = "WebStorm";
      genericName = "IDE for Web Development";
      comment = "JetBrains WebStorm";
      exec = "webstorm %u";
      icon = "webstorm";
      terminal = false;
      categories = [
        "Development"
        "IDE"
      ];
      type = "Application";
    };

    webstorm-light = {
      name = "WebStorm (LightEdit)";
      genericName = "Lightweight Code Editor";
      comment = "JetBrains WebStorm in LightEdit mode";
      exec = "webstorm -e %F";
      icon = "webstorm";
      terminal = false;
      categories = [
        "Development"
        "TextEditor"
      ];
      type = "Application";
    };
  };

  # -------------------------------------------------------------------------
  # 🎯 TARGET 1: GNOME
  # -------------------------------------------------------------------------
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      text-scaling-factor = 1.25;
    };
    "org/gnome/mutter" = {
      experimental-features = [ "scale-monitor-framebuffer" ]; # Enables 125% fractional scaling UI
    };
  };

  # -------------------------------------------------------------------------
  # 🎯 TARGET 2: HYPRLAND / SWAY / OTHER MINIMAL WAYLAND COMPOSITORS
  # -------------------------------------------------------------------------
  services.kanshi = {
    enable = true;
    systemdTarget = "graphical-session.target";
    settings = [
      {
        profile.name = "personal-desktop";
        profile.outputs = [
          {
            criteria = "HDMI-1";
            mode = "3200x1800@60Hz";
            scale = 1.25;
            position = "0,0";
          }
        ];
      }
    ];
  };

  # -------------------------------------------------------------------------
  # 🎯 TARGET 3: KDE PLASMA 6
  # -------------------------------------------------------------------------
  # Turns off Plasma's background daemon so it doesn't fight your settings
  xdg.configFile."kdeglobals".text = ''
    [BackgroundServices]
    kscreen=false
  '';

  # Packages
  home.packages = with pkgs; [
    htop
    btop
  ];

  # Shell aliases
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -la";

      # Commit and push changes. Rebuild flake and switch
      mj-sys-update = ''
        cd ~/nixos && \
        git add . && \
        echo "=== Commit message ===" && \
        read -r msg && \
        git commit -m "$msg" && \
        sudo nixos-rebuild switch --flake .#desktop && \
        git push
      '';
    };
  };

  programs.git = {
    enable = true;

    # Modern structure maps directly into the backend settings schema
    settings = {
      user = {
        name = "Mika Jauhonen";
        email = "me@mika.xyz"; # Replace with your actual email
      };

      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        df = "diff";
        graph = "log --graph --oneline --all --decorate";
      };

      init = {
        defaultBranch = "main";
      };

      pull = {
        rebase = true;
      };

      core = {
        editor = "vim";
      };
    };
  };
}
