{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  qt6,
  kdePackages,
}:

stdenv.mkDerivation {
  pname = "kde-windows-modern-systemtray";
  version = "1.1.2";
  dontWrapQtApps = true;

  src = fetchFromGitHub {
    owner = "Jeysef";
    repo = "KDE-Windows-Modern";
    rev = "7361bdd93f2d26d847c8d88de2a9d1a6ebc8bb0f";
    hash = "sha256-cBoa9NFKHqqiXrSiDMKu+JddNW/xM/JpF28DnHWBEKk=";
  };

  sourceRoot = "source/plasma/applets/org.kde.windowsmodern.systemtray";

  nativeBuildInputs = [
    cmake
    kdePackages.extra-cmake-modules
    ninja
  ];

  buildInputs = [
    qt6.qtbase
    qt6.qtdeclarative

    kdePackages.kconfig
    kdePackages.kiconthemes
    kdePackages.ki18n
    kdePackages.kio
    kdePackages.kjobwidgets
    kdePackages.kservice
    kdePackages.kitemmodels
    kdePackages.kwindowsystem
    kdePackages.kxmlgui
    kdePackages.kpackage
    kdePackages.libplasma
  ];

  cmakeFlags = [
    "-GNinja"
    "-DCMAKE_BUILD_TYPE=Release"
  ];

  installPhase = ''
    runHook preInstall

    install -Dm755 \
      "$PWD/lib/plasma/applets/org.kde.windowsmodern.systemtray.so" \
      "$out/lib/qt-6/plugins/plasma/applets/org.kde.windowsmodern.systemtray.so"

    runHook postInstall
  '';

  meta = {
    description = "Windows Modern System Tray applet for KDE Plasma";
    homepage = "https://github.com/Jeysef/KDE-Windows-Modern";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
  };
}
