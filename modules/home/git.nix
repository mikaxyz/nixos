{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;

    # Writes to ~/.config/git/ignore
    ignores = [
      ".mika/"
      ".idea/"
    ];

    settings = {
      user = {
        name = "Mika Jauhonen";
        email = "me@mika.xyz";
      };

      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        df = "diff";
        graph = "log --graph --oneline --all --decorate";
      };

      init = {
        defaultBranch = "main";
      };

      pull = {
        rebase = true;
      };

      core = {
        editor = "vim";
      };
    };
  };
}
