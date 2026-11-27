{ config, lib, pkgs, ... }:

let
  systemTray = pkgs.callPackage ../../../pkgs/kde-windows-modern/systemtray.nix { };

  pluginDir = "${systemTray}/lib/qt-6/plugins";
  systemPluginDir = "/run/current-system/sw/lib/qt-6/plugins";

  plasmashellLauncher = pkgs.writeShellScript "plasmashell-windows-modern" ''
    extra="${pluginDir}:${systemPluginDir}"
    result="''${QT_PLUGIN_PATH-}"

    old_ifs="$IFS"
    IFS=:
    for path in $extra; do
      case ":$result:" in
        *":$path:"*) ;;
        *)
          if [ -n "$result" ]; then
            result="$result:$path"
          else
            result="$path"
          fi
          ;;
      esac
    done
    IFS="$old_ifs"

    export QT_PLUGIN_PATH="$result"

    qmlExtra="${pkgs.kdePackages.ksvg}/lib/qt-6/qml:${pkgs.kdePackages.kitemmodels}/lib/qt-6/qml:${pkgs.kdePackages.kdeclarative}/lib/qt-6/qml:${pkgs.kdePackages.plasma5support}/lib/qt-6/qml"
    qmlResult="''${QML2_IMPORT_PATH-}"

    old_ifs="$IFS"
    IFS=:
    for path in $qmlExtra; do
      case ":$qmlResult:" in
        *":$path:"*) ;;
        *)
          if [ -n "$qmlResult" ]; then
            qmlResult="$qmlResult:$path"
          else
            qmlResult="$path"
          fi
          ;;
      esac
    done
    IFS="$old_ifs"

    export QML2_IMPORT_PATH="$qmlResult"
    exec ${pkgs.kdePackages.plasma-workspace}/bin/plasmashell "$@"
  '';
in
{
  config = lib.mkIf config.services.desktopManager.plasma6.enable {
    systemd.user.services."plasma-plasmashell" = {
      overrideStrategy = "asDropin";
      serviceConfig.ExecStart = lib.mkForce [ "" "${plasmashellLauncher} --no-respawn" ];
    };
  };
}
