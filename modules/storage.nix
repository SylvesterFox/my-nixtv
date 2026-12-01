{ pkgs, ... }:

{
 services.samba.settings.global.security = "user";

 users.users.dragofox_smb = {
  isNormalUser = true;
  group = "media";
  createHome = false;
}; 
 
 users.users.dragofox.extraGroups = [ "media" ];
 users.users.dragofox_smb.extraGroups = [ "media" ];
 systemd.tmpfiles.rules = [
  "d /mnt/disk1 777 dragofox_smb dragofox_smb - -"
 ];

 fileSystems."/mnt/disk1" = {
  device = "/dev/disk/by-uuid/3f9a060f-d7d4-4057-b68c-753a775f3d5e";
  fsType = "ext4";

  options = [
    	   "nofail"
    	   "noatime"
    	   "x-systemd.automount"
  	];
   };

   users.groups.media = {};
   
   services.samba = {
    enable = true;
    openFirewall = true;

    settings = {
      global = {
        workgroup = "WORKGROUP";
        "server string" = "NixOS Media Center";
      };

      Media = {
        path = "/mnt/disk1";
        "read only" = "no";
        browseable = "yes";
        "valid users" = "dragofox_smb";
      };
    };
  };


}
