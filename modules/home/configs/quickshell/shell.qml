
import Quickshell
import QtQuick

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
                    model: 4

                    Rectangle {
                        required property int index

                        width: 25
                        height: 25
                        radius: 9
                        color: index === 0 ? "#cba6f7" : "#313244"

                        Text {
                            anchors.centerIn: parent
                            text: index + 1
                            color: index === 0 ? "#181825" : "#cdd6f4"
                            font.pixelSize: 12
                            font.bold: true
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

