{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -la";

      # Commit and push changes. Rebuild flake and switch
      mj-sys-update = ''
        cd ~/nixos && \
        git add . && \
        echo "=== Commit message ===" && \
        read -r msg && \
        git commit -m "$msg" && \
        sudo nixos-rebuild switch --flake .#desktop && \
        git push
      '';
    };
  };
}
