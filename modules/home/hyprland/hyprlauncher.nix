{ pkgs, lib, ... }:

{
  services.hyprlauncher = {
    enable = true;
    settings = {
      cache = {
        enabled = true;
      };
      finders = {
        desktop_icons = true;
        math_prefix = "=";
      };
      general = {
        grab_focus = true;
      };
      ui = {
        window_size = "520 520";
      };
    };
  };

  systemd.user.services.hyprlauncher.Service.ExecStart =
    lib.mkForce "${lib.getExe pkgs.hyprlauncher} -d";
}
