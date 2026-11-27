
{ config, pkgs, ... }:

{
  services.jellyfin = {
    enable = true;
    openFirewall = true;
  };

  # Доступ Jellyfin к медиадискам
  users.users.jellyfin.extraGroups = [ "media" ];

  environment.systemPackages = with pkgs; [
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
    qbittorrent
  ];
}

