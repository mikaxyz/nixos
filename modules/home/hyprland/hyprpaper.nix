{ pkgs, ... }:

let
  wallpaperDir = "/home/mika/Pictures/Walls";
  randomWallpaper = pkgs.writeShellScript "random-wallpaper" ''
    IMG=$(${pkgs.findutils}/bin/find "${wallpaperDir}" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | ${pkgs.coreutils}/bin/shuf -n 1)
    if [ -n "$IMG" ]; then
      ${pkgs.hyprland}/bin/hyprctl hyprpaper wallpaper ",$IMG,cover"
    fi
  '';
in
{

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
    };
  };

  systemd.user.services.random-wallpaper = {
    Unit = {
      Description = "Set a random wallpaper via hyprpaper";
      After = [ "hyprpaper.service" ];
      Requires = [ "hyprpaper.service" ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${randomWallpaper}";
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  systemd.user.timers.random-wallpaper = {
    Unit = {
      Description = "Rotate wallpaper periodically";
    };
    Timer = {
      OnBootSec = "10s";
      OnUnitActiveSec = "15m";
    };
    Install = {
      WantedBy = [ "timers.target" ];
    };
  };
}
