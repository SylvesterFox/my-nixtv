
{ pkgs, ... }:


let
  launchertv = pkgs.callPackage ../launchertv.nix { };
in

{
  services.xserver.enable = true;

  services.xserver.windowManager.openbox.enable = true;
  
  services.xserver.displayManager.lightdm.enable = true;
  
  services.displayManager.defaultSession = "none+openbox";
  
  services.displayManager.autoLogin = {
    enable = true;
    user = "dragofox";
  };
  
  services.xserver.xkb = {
    layout = "us,ru";
    options = "grp:alt_shift_toggle";
  };

  

  # Звук HDMI, Bluetooth и приложения
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  xdg.portal = {
   enable = true;
   extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  security.rtkit.enable = true;

  hardware.bluetooth.enable = true;

  services.blueman.enable = true;

  services.flatpak.enable = true;
  

  services.pipewire.wireplumber.extraConfig."51-hdmi-default" = {
  	"monitor.alsa.rules" = [
    	{
      	matches = [
        {
          "node.name" = "alsa_output.pci-0000_01_00.1.hdmi-stereo-extra1";
        }
      	];
      	actions = {
        	update-props = {
          		"priority.session" = 2000;
        	};
      	  };
    	 }
  	];
      };

  environment.systemPackages = with pkgs; [
    flatpak
    firefox
    chromium
    vlc
    kodi
    mpv
    pavucontrol
    blueman
    xrandr
    xset
    xprop
    xinput
    xmodmap
    launchertv
    wmctrl
    kitty
    thunar
  ];

    environment.etc."xdg/openbox/autostart".text = ''
    xset s off
    xset -dpms
    xset s noblank
    export QT_QUICK_BACKEND=software
    export QT_OPENGL=software

    launchertv &

    (
      sleep 5
      wmctrl -l
      wmctrl -r "LauncherTV" -b add,fullscreen
    ) &
    
  '';
}

