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

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.upower.enable = true;
  hardware.bluetooth.enable = true;

  boot.initrd.luks.devices."luks-1fce3b94-3757-4187-98dd-a9bb99cda23b" = {
    device = "/dev/disk/by-uuid/1fce3b94-3757-4187-98dd-a9bb99cda23b";
    allowDiscards = true;
  };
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

  # MacBook Fan Control
  services.thermald.enable = true;
  services.power-profiles-daemon.enable = true;
  services.mbpfan = {
    enable = true;
    settings.general = {
      low_temp = 55;
      high_temp = 75;
      max_temp = 85;
    };
  };

  environment.etc."libinput/local-overrides.quirks".text = ''
    [Apple MacBook Keyboard Internal]
    MatchName=Apple Inc. Apple Internal Keyboard / Trackpad
    AttrKeyboardIntegration=internal

    [keyd Virtual Keyboard Internal]
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';

  services.udev.extraRules = ''
    SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="05ac", ATTRS{idProduct}=="0290", ENV{ID_INPUT_TOUCHPAD}=="1", ENV{ID_INPUT_TOUCHPAD_INTEGRATION}="internal"
  '';
}
