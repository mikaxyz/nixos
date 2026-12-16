{ config, pkgs, ... }:
{
  programs.ashell = {
    enable = true;
    systemd.enable = true;

    settings = {
      position = "Top";

      window_title = {
        mode = "Title";
        truncate_title_after_length = 62;
      };

      modules = {
        left = [
          "Workspaces"
          "WindowTitle"
        ];
        center = [ "Tempo" ];
        right = [
          "KeyboardLayout"
          "Tray"
          "SystemInfo"
          "Settings"
        ];
      };

      tempo = {
        clock_format = "%Y-%m-%d %H:%M";
      };

      workspaces = {
        enable_workspace_filling = true;
      };
    };
  };
}
