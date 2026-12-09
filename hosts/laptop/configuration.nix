{
  config,
  lib,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "mika-laptop";

  boot.initrd.luks.devices."luks-1fce3b94-3757-4187-98dd-a9bb99cda23b".device =
    "/dev/disk/by-uuid/1fce3b94-3757-4187-98dd-a9bb99cda23b";

  # Mac wifi
  nixpkgs.config.allowInsecurePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "broadcom-sta"
    ];

  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
  boot.kernelModules = [ "wl" ];
  boot.blacklistedKernelModules = [
    "b43"
    "bcma"
    "ssb"
    "brcmsmac"
  ];
}
