{
  services,
  pkgs,
  users,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./keyboard.nix
  ];

  networking.hostName = "mika-desktop";

  services.gvfs.enable = true;
  services.udisks2.enable = true;

  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/b1bb6d06-069e-4752-b539-68a19d47149a";
    fsType = "ext4";
    options = [
      "nofail"
      "x-gvfs-show"
    ];
  };

  # Sunshine
  networking.interfaces.eno1.wakeOnLan.enable = true;

  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };

  hardware.uinput.enable = true;
  users.users."mika".extraGroups = [
    "uinput"
    "input"
  ];

  # qbittorrent
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      59084
      8088
    ];
    allowedUDPPorts = [ 59084 ];
  };
  environment.systemPackages = with pkgs; [
    qbittorrent
  ];
}
