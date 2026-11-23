{ config, pkgs, ... }:
{
  programs.ashell = {
    enable = true;
    systemd.enable = true;

    settings = {
      position = "Top";

      modules = {
        left = [
          "Workspaces"
          "WindowTitle"
        ];
        center = [ "Clock" ];
        right = [
          "Tray"
          "SystemInfo"
          "Settings"
        ];
      };

      workspaces = {
        enable_workspace_filling = true;
      };
    };
  };
}
