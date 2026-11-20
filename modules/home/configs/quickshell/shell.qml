
import Quickshell
import QtQuick
import Quickshell.Hyprland

PanelWindow {
    id: root

    anchors {
        top: true
        left: true
        right: true
    }

    margins.top: 12
    implicitHeight: 76
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    Rectangle {
        id: island

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter

        width: 850
        height: 58
        radius: 22

        color: "#181825"
        border.width: 1
        border.color: "#45475a"

        Row {
            anchors.fill: parent
            anchors.leftMargin: 24
            anchors.rightMargin: 24
            spacing: 22

            // Workspaces
            Row {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 12

                Repeater {
    model: Hyprland.workspaces

    delegate: Rectangle {
        required property var modelData

        width: 30
        height: 30
        radius: 10

        color: modelData.isActive
            ? "#cba6f7"
            : "#313244"

        Behavior on color {
            ColorAnimation {
                duration: 180
            }
        }

        Text {
            anchors.centerIn: parent

            text: modelData.id
            color: modelData.isActive
                ? "#181825"
                : "#cdd6f4"

            font.pixelSize: 12
            font.bold: true
        }

        MouseArea {
            anchors.fill: parent

            onClicked: {
                Hyprland.dispatch(
                    "workspace " + modelData.id
                )
            }
        }
    }
}                       
            Item {
                width: 1
                height: 1
            }

            // Clock
            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: Qt.formatDateTime(new Date(), "HH:mm")
                color: "#cdd6f4"
                font.pixelSize: 19
                font.bold: true
            }

            Item {
                width: 1
                height: 1
            }

            // System indicators
            Row {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 17

                Text {
                    text: "󰤨"
                    color: "#a6e3a1"
                    font.pixelSize: 19
                }

                Text {
                    text: "󰂯"
                    color: "#89b4fa"
                    font.pixelSize: 19
                }

                Text {
                    text: "󰕾"
                    color: "#cba6f7"
                    font.pixelSize: 19
                }

                Text {
                    text: "󰁹"
                    color: "#a6e3a1"
                    font.pixelSize: 19
                }
            }
        }
    }
}

