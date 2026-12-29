{ config, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        # TODO: Fix this when yubikey is close to keyboard...
        # identityFile = "~/.ssh/id_ed25519_sk";
        identityFile = "~/.ssh/id_ed25519";
        serverAliveInterval = 60;
        serverAliveCountMax = 3;
      };
      "mikaxyz00" = {
        Port = 2222;
        HostName = "157.180.70.178";
        User = "mika";
      };
      "filomon" = {
        HostName = "192.168.1.136";
        User = "root";
        identityFile = "~/.ssh/id_ed25519";
      };
    };
  };
}
