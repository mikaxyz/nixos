{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -la";

      mj-nixos-check = "sudo nixos-rebuild dry-activate --flake ~/nixos";

      mj-nixos-switch = "sudo nixos-rebuild switch --flake ~/nixos";

      mj-nixos-commit = ''
        cd ~/nixos && \
        git add . && \
        echo "=== Commit message ===" && \
        read -r msg && \
        git commit -m "$msg" && \
        sudo nixos-rebuild switch --flake . && \
        git push
      '';
    };
  };
}
