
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
    qbittorrent-nox
  ];

  services.qbittorrent = {
    enable = true;

    user = "dragofox_smb";
    group = "media";

    webuiPort = 8080;
    openFirewall = true;
  };

  services.jackett = {
    enable = true;
    openFirewall = true;
    port = 9117;
  };
}

