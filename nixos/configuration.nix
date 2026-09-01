# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix # Include the results of the hardware scan.
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "algebra1"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;
  networking.nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];
  networking.networkmanager.dns = "none";  

  #networking.extraHosts = ''
  #  127.0.0.1 voz.vn
  #  ::1 voz.vn
  #  127.0.0.1 pinterest.com
  #  ::1 pinterest.com
  #  127.0.0.1 www.pinterest.com
  #  ::1 www.pinterest.com
  #  127.0.0.1 subsource.net
  #  ::1 subsource.net
  #  127.0.0.1 soundcloud.com
  #  ::1 soundcloud.com
  #  127.0.0.1 threads.com
  #  ::1 threads.com
  #  127.0.0.1 instagram.com
  #  ::1 instagram.com
  #  127.0.0.1 instagram.com
  #  ::1 instagram.com
  #  127.0.0.1 facebook.com
  #  ::1 facebook.com
  #  127.0.0.1 www.facebook.com
  #  ::1 www.facebook.com
  #  127.0.0.1 tiktok.com
  #  ::1 tiktok.com
  #  127.0.0.1 www.tiktok.com
  #  ::1 www.tiktok.com
  #  127.0.0.1 youtube.com
  #  ::1 youtube.com
  #  127.0.0.1 www.youtube.com
  #  ::1 www.youtube.com
  #  127.0.0.1 reddit.com
  #  ::1 reddit.com
  #  127.0.0.1 www.reddit.com
  #  ::1 www.reddit.com
  #'';

  time.timeZone = "Asia/Ho_Chi_Minh";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-gtk
      fcitx5-lua
      fcitx5-bamboo
    ];
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.displayManager.autoLogin = {
    enable = true;
    user = "blue";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };


  services.flatpak.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.blue = {
    isNormalUser = true;
    description = "blue";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "kvm" ];
    shell = pkgs.fish;
    packages = with pkgs; [
    ];
  };

  programs = {
    fish.enable = true;
    firefox.enable = true;
  };

  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  environment.systemPackages = with pkgs; [
    vim
    qt6Packages.fcitx5-configtool
    fcitx5-bamboo
    arduino
    libgcc
    libgccjit
    gnumake
  ];

  environment.sessionVariables = {
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
  };

  system.stateVersion = "25.11";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    nerd-fonts.symbols-only
  ];

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
    };
  };
  virtualisation.spiceUSBRedirection.enable = true;

  programs.hyprland = {
    enable = true;

    # Recommended by current NixOS documentation
    withUWSM = true;

    xwayland.enable = true;
  };

}
