{
  config,
  pkgs,
  inputs,
  ...
}:

{
  system.stateVersion = "26.05";

  imports = [
    ./modules/nixos/hyprland.nix
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.overlays = [
    inputs.tidemail.overlays.default
  ];
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    nixfmt
    yubikey-manager
    jetbrains.webstorm
    mangohud
    protonup-qt
    lutris
    bottles
    heroic
    adwaita-icon-theme
    bibata-cursors
    (pkgs.symlinkJoin {
      name = "mumble";
      paths = [ pkgs.mumble ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/mumble --set DISABLE_RTKIT 1
      '';
    })
    tidemail
    ungoogled-chromium
    appimage-run
    gearlever
    yazi
    openra
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    font-awesome
  ];

  environment.variables.EDITOR = "vim";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 3;

  # Quiet boot
  boot.consoleLogLevel = 3;
  boot.kernelParams = [
    "quiet"
    "splash"
    "boot.shell_on_fail"
    "udev.log_priority=3"
    "rd.systemd.show_status=auto"
  ];
  systemd.services.NetworkManager-wait-online.enable = false;

  networking.networkmanager.enable = true;
  networking.nameservers = [
    "1.1.1.1"
    "1.0.0.1"
    "2606:4700:4700::1111"
    "2606:4700:4700::1001"
  ];
  networking.networkmanager.dns = "systemd-resolved";

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      Domains = [ "~." ];
      DNSOverTLS = "true";
      FallbackDNS = [
        "1.1.1.1"
        "1.0.0.1"
        "2606:4700:4700::1111"
        "2606:4700:4700::1001"
      ];
    };
  };

  time.timeZone = "Europe/Stockholm";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "sv_SE.UTF-8";
    LC_IDENTIFICATION = "sv_SE.UTF-8";
    LC_MEASUREMENT = "sv_SE.UTF-8";
    LC_MONETARY = "sv_SE.UTF-8";
    LC_NAME = "sv_SE.UTF-8";
    LC_NUMERIC = "sv_SE.UTF-8";
    LC_PAPER = "sv_SE.UTF-8";
    LC_TELEPHONE = "sv_SE.UTF-8";
    LC_TIME = "sv_SE.UTF-8";
  };

  services.fstrim.enable = true;
  services.printing.enable = false;
  services.pcscd.enable = true; # YubiKey
  services.openssh.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;

  # Desktop Environment
  services.displayManager = {
    gdm.enable = true;
    defaultSession = "hyprland-uwsm";
    autoLogin = {
      enable = true;
      user = "mika";
    };
  };
  # services.displayManager.lightdm.enable = false;

  # Keyboard
  services.xserver.xkb = {
    layout = "us,se";
    variant = "";
  };
  console.keyMap = "us";

  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [
          "*"
          "-1209:0002" # Dont apply for moonlight clients
        ];
        settings = {
          main = {
            capslock = "overload(control, macro(esc))";
            esc = "f13";
          };
        };
      };
    };
  };

  # Sound
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;

  # Users
  users.users."mika" = {
    isNormalUser = true;
    description = "Mika Jauhonen";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      #  thunderbird
    ];
  };

  # Programs
  programs.xfconf.enable = true;
  programs.firefox.enable = true;

  programs.steam.enable = true;
  programs.steam.gamescopeSession.enable = true;
  programs.gamemode.enable = true;
}
