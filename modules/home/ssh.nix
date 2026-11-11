{ config, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks = {
      "*" = {
        identityFile = "~/.ssh/id_ed25519_sk";
        serverAliveInterval = 60;
        serverAliveCountMax = 3;
      };
    };
  };
}
