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

  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
  '';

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
  services.mbpfan = {
    enable = true;
    settings.general = {
      low_temp = 55;
      high_temp = 75;
      max_temp = 85;
    };
  };

  # AC/battery tuning
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 0;

      # Aggressive PCIe power saving for NVMe adapter
      PCIE_ASPM_ON_AC = "default";
      PCIE_ASPM_ON_BAT = "default";
      RUNTIME_PM_ON_AC = "on";
      RUNTIME_PM_ON_BAT = "auto";
    };
  };

  boot.kernelParams = [
    "hid_apple.fnmode=2"
    # Allow NVMe deep idle states
    "nvme_core.default_ps_max_latency_us=5000"
    "mem_sleep_default=deep"
  ];

  # Intel thermal management
  services.thermald.enable = true;

  # Prevent overnight NVMe standby drain
  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "45min";
  };
  services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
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
