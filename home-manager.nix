{ config, pkgs, ... }:

{
  home.stateVersion = "26.05";

  imports = [
    ./modules/home/ashell.nix
    ./modules/home/bash.nix
    ./modules/home/firefox.nix
    ./modules/home/git.nix
    ./modules/home/hyprland.nix
    ./modules/home/lazygit.nix
    ./modules/home/ssh.nix
    # ./modules/home/waybar.nix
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
}
