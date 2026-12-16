{ pkgs, config, ... }:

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

  # Symlink dotfile(s)
  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos/modules/home/hyprland.lua";

}
