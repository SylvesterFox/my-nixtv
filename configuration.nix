{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      ./modules/desktop.nix
      ./modules/storage.nix
      ./modules/media.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos-btw"; 


  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "ru_RU.UTF-8";
  console.keyMap = "ru";

  hardware.graphics.enable = true;

  users.users.dragofox = {
    isNormalUser = true;
    description = "Media Center User";
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "media"
      "docker"
    ];
  };
  
  nix.settings.experimental-features = [
  "nix-command"
  "flakes"
  ];

  environment.systemPackages = with pkgs; [
    git
    wget
    curl
    htop
    btop
    pciutils
    usbutils
    smartmontools
    lm_sensors
    fastfetch
    unzip
    nano
    vim
    ffmpeg
    alsa-utils
    docker
    docker-compose
  ];

  networking.networkmanager.enable = true;

  services.openssh.enable = true;
  
  virtualisation.docker.enable = true;

  services.logind.settings.Login = {
  HandleSuspendKey = "ignore";
  HandleLidSwitch = "ignore";
  HandleLidSwitchExternalPower = "ignore";
  HandleLidSwitchDocked = "ignore";
  IdleAction = "ignore";
  };

  systemd.sleep.settings.Sleep = {
  AllowSuspend = "no";
  AllowHibernation = "no";
  AllowSuspendThenHibernate = "no";
  AllowHybridSleep = "no";
  };

  
  system.stateVersion = "26.05"; # Did you read the comment?

}

