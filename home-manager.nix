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

  # Packages
  home.packages = with pkgs; [
    htop
    btop
  ];
}
