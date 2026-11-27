{ pkgs, ... }:

{
 services.samba.settings.global.security = "user"; 

 systemd.tmpfiles.rules = [
  "d /mnt/disk 777 dragofox_smb dragofox_smb - -"
 ];

 fileSystems."/mnt/disk1" = {
  device = "/dev/disk/by-uuid/3e536ab2-8124-487d-b386-84efe9fece02";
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
