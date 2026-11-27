
{ pkgs, ... }:

let
  bigscreen = pkgs.writeShellScriptBin "plasma-bigscreen-session" ''
    export QT_ENABLE_GLYPH_CACHE_WORKAROUND=1
    export PLASMA_INTEGRATION_USE_PORTAL=1
    export PLASMA_PLATFORM=mediacenter
    export QT_FILE_SELECTORS=mediacenter
    export PLASMA_DEFAULT_SHELL=org.kde.plasma.bigscreen

    export XDG_CONFIG_DIRS="$HOME/.config/plasma-bigscreen:/etc/xdg:$XDG_CONFIG_DIRS"

    ${pkgs.kdePackages.plasma-bigscreen}/bin/plasma-bigscreen-envmanager --apply-settings

    exec ${pkgs.dbus}/bin/dbus-run-session \
      ${pkgs.kdePackages.kwin}/bin/kwin_wayland \
      "${pkgs.kdePackages.plasma-workspace}/bin/plasmashell" \
      -p org.kde.plasma.bigscreen
  '';

  bigscreenSession = pkgs.runCommand "plasma-bigscreen-session" {
     passthru.providedSessions = [ "plasma-bigscreen" ];
    } ''
    mkdir -p $out/share/wayland-sessions
    cat > $out/share/wayland-sessions/plasma-bigscreen.desktop <<EOF
    [Desktop Entry]
    Name=Plasma Bigscreen
    Comment=KDE Plasma Bigscreen
    Exec=${bigscreen}/bin/plasma-bigscreen-wayland
    Type=Application
    DesktopNames=KDE
    EOF
  '';
in

{
  services.xserver.enable = false;

  services.desktopManager.plasma6.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.displayManager.sessionPackages = [
    bigscreenSession
  ];


  services.displayManager.defaultSession = "plasma";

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

  security.rtkit.enable = true;

  hardware.bluetooth.enable = true;

  services.blueman.enable = true;

  services.flatpak.enable = true;

  environment.systemPackages = with pkgs; [
    flatpak
    firefox
    chromium
    vlc
    kodi
    mpv
    pavucontrol
    blueman
    kdePackages.kate
    kdePackages.plasma-bigscreen
    kdePackages.kdeconnect-kde
  ];
}

