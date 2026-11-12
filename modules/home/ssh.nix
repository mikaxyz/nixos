{ config, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks = {
      "*" = {
        # TODO: Fix this when yubikey is close to keyboard...
        # identityFile = "~/.ssh/id_ed25519_sk";
        identityFile = "~/.ssh/id_ed25519";
        serverAliveInterval = 60;
        serverAliveCountMax = 3;
      };
    };
  };
}
