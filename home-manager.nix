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
    ./modules/home/rofi.nix
    ./modules/home/ssh.nix
    # ./modules/home/waybar.nix
  ];

  programs.kitty = {
    enable = true;
    themeFile = "adwaita_darker";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      background_opacity = "0.9";
      window_padding_width = 8;
    };
  };

  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "adwaita";
    style = {
      name = "adwaita-dark";
      package = [
        pkgs.adwaita-qt
        pkgs.adwaita-qt6
      ];
    };
  };

  xdg.desktopEntries.vera20k = {
    name = "VERA20K";
    genericName = "Real-time strategy game";
    exec = "env DESKTOPINTEGRATION=1 appimage-run /home/mika/AppImages/vera20k.appimage";
    icon = "/home/mika/AppImages/.icons/vera20k.png";
    categories = [
      "Game"
      "StrategyGame"
    ];
  };

  # Packages
  home.packages = with pkgs; [
    htop
    btop
  ];
}
