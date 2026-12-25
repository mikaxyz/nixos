{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    via
  ];

  services.udev.packages = with pkgs; [
    via
    qmk-udev-rules
  ];

  # Fallback permission rule for Royal Kludge (Vendor ID 342d)
  services.udev.extraRules = ''
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", MODE="0660", GROUP="users", TAG+="uaccess"
  '';

  hardware.keyboard.qmk.enable = true;
}
