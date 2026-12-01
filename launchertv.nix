
{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper
, python3, qt6, xorg }:

let
  pythonEnv = python3.withPackages (ps: [
    ps.pyside6
  ]);
in
stdenvNoCC.mkDerivation {
  pname = "launchertv";
  version = "unstable";

  src = fetchFromGitHub {
    owner = "Dgmtnz";
    repo = "LauncherTV";
    rev = "main";
    hash = "sha256-ZmwIFVKtGL/VWBDiifP4soeOJoEy3ea+3ldAff7xbSA=";
  };

  nativeBuildInputs = [
    makeWrapper
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtdeclarative
    xorg.libX11
  ];

  dontBuild = true;

  installPhase = ''
    mkdir -p $out/share/launchertv
    mkdir -p $out/bin

    cp -r main.py backend qml $out/share/launchertv/
    
    substituteInPlace $out/share/launchertv/backend/models.py \
      --replace-fail \
      'DESKTOP_DIRS = [' \
      'DESKTOP_DIRS = [
    Path("/run/current-system/sw/share/applications"),
    Path("/home/dragofox/.local/share/flatpak/exports/share/applications"),
    Path("/var/lib/flatpak/exports/share/applications"),'

    makeWrapper ${pythonEnv}/bin/python $out/bin/launchertv \
      --add-flags "$out/share/launchertv/main.py" \
      --prefix PATH : ${
        lib.makeBinPath [
          xorg.xprop
          xorg.xinput
          xorg.xmodmap
        ]
      }
  '';

  meta = {
    description = "Android TV style Linux launcher";
    homepage = "https://github.com/Dgmtnz/LauncherTV";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}

