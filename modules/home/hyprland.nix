{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wofi
    thunar
    hyprlauncher
    kitty
    hyprpaper
    dunst
    wl-clipboard
  ];

  imports = [
    ./hyprland/hyprlauncher.nix
    ./hyprland/hyprpaper.nix
  ];

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  # Silence GNOME's IBus popup when running Hyprland via UWSM
  xdg.configFile."autostart/ibus-daemon.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=IBus Daemon
    Hidden=true
    NotShowIn=Hyprland;
  '';

  # Link your Lua configuration
  xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;
}
